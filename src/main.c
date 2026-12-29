#include <math.h>
#include <stdbool.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <unistd.h>

// j'ai fais ce code après avoir vu la vidéo de
// @Tsoding ça m'a donné envie de m'y pencher

typedef struct rgb {
    uint8_t r;
    uint8_t g;
    uint8_t b;
} rgb;

// \033[38;2;255;0;0m#
#define head "\033[38;2;%u;%u;%um"
#define tail "\033[0m"
#define ArgRGB(color) (color).r, (color).g, (color).b
#define defRGB(r1, g1, b1)                                                               \
    (rgb) { .r = (r1), .g = (g1), .b = (b1) }


// getting the position of point in a RGB triangle
//
//          C1^
//           /|\
//          / | \            (u1)
//         /  |  \       u = (u2)
//        /  | u1 \          (u3)
//       /   |     \
//      /   /*-_ u3 \
//     /  /  P  "-_  \
//    / /u2        "-_\
//   //_______________"\
//  C2                 C3
//
// we can deduce the following relationship :
//
//     | u1 + u2 + u3 = 1
//     \ C1*u1 + C2*u2 + C3*u3 = P
//
// <=> | u1 + u2 + u3 = 1
//     | x1*u1 + x2*u2 + x3*u3 = x
//     \ y1*u1 + y2*u2 + y3*u3 = y
//
// but we know that : u3 = 1 - u1 - u2
//
// <=> | x1*u1 + x2*u2 + x3 - x3*u1 - x3*u2 = x
//     \ y1*u1 + y2*u2 + y3 - y3*u1 - y3*u2 = y
//
// <=> | u1*(x1 - x3) + u2*(x2 - x3)  = x - x3
//     \ u1*(y1 - y3) + u2*(y2 - y3)  = y - y3
//
// we can also write it in its matrix form :
//      Au = b
//   (x1 - x3  x2 - x3) *  (u1) = (x - x3)
//   (y1 - y3  y2 - y3)    (u2)   (y - y3)
//
// next, we solve it using the inverse matrix :
//      A^{-1}Au = A^{-1}b
//  <=> u = A^{-1}b
//
// where A^{-1} is :  (d -b)
//                    (-c a)
//                    ——————
//                    det(A)
//
// det(A) = (x1 - x3) * (y2 - y3) - (x2 - x3) * (y1 - y3)
//
// A^{-1} b = ( (y2 - y3) -(x2 - x3)) (x - x3)
//            (-(y1 - y3)  (x1 - x3)) (y - y3)
//            ————————————————————————————————
//      (x1 - x3) * (y2 - y3) - (x2 - x3) * (y1 - y3)
//
// we finally obtain the vector u :
//
//      (u1)   ( ((y2 - y3) * (x - x3) - (x2 - x3) * (y - y3)) /
//               ((x1 - x3) * (y2 - y3) - (x2 - x3) * (y1 - y3)) )
//  u = (u2) = ( ((x1 - x3) * (y - y3) - (y1 - y3) * (x - x3)) /
//               ((x1 - x3) * (y2 - y3) - (x2 - x3) * (y1 - y3)) )
//      (u3)   ( 1 - u1 - u2 )

bool render(char *file_path, int w, int h, rgb *pixel) {
    FILE *file = fopen(file_path, "w");
    if (file == NULL) {
        printf("incorrect file path not found\n");
        return false;
    }
    fprintf(file, "P3 %d %d %d\n", w, h, 255);
    for (int i = 0; i < w * h; i++) {
        fprintf(file, "%u %u %u ", ArgRGB(pixel[i]));
    }
    fclose(file);
    return true;
}

typedef struct {
    const char *path;
    const int W;
    const int H;
    const int scale;
    float radius;
    float start_angle;
    float n_frame;
    rgb clr_1;
    rgb clr_2;
    rgb clr_3;
} info_gif;

bool render_img_triangle(info_gif info) {

    const char *path = info.path;
    const int W = info.W;
    const int H = info.H;
    const int scale = info.scale;
    float radius = info.radius;
    float angle = info.start_angle;
    float n_frame = info.n_frame;
    rgb clr_1 = info.clr_1;
    rgb clr_2 = info.clr_2;
    rgb clr_3 = info.clr_3;

    if (radius > fmin((float)W / 2, (float)H / 2)) {
        radius = fmin((float)W / 2, (float)H / 2);
    }
    char buffer_file_name[64];
    float da = 2.0f * M_PI / n_frame;
    rgb *frame = malloc(sizeof(rgb)*(W * H * scale * scale));
    rgb clr_p;

    for (int i = 0; i < n_frame; i++) {

        float x1 = cosf(angle + 2 * M_PI / 3 * 0) * radius + (float)W / 2;
        float y1 = sinf(angle + 2 * M_PI / 3 * 0) * radius + (float)H / 2;
        float x2 = cosf(angle + 2 * M_PI / 3 * 1) * radius + (float)W / 2;
        float y2 = sinf(angle + 2 * M_PI / 3 * 1) * radius + (float)H / 2;
        float x3 = cosf(angle + 2 * M_PI / 3 * 2) * radius + (float)W / 2;
        float y3 = sinf(angle + 2 * M_PI / 3 * 2) * radius + (float)H / 2;

        angle += da;

        // très bourrin mais ça suffit
        float det = ((x1 - x3) * (y2 - y3) - (x2 - x3) * (y1 - y3));
        for (float y = 0; y < H; y++) {
            for (float x = 0; x < W; x++) {
                float u1 = ((y2 - y3) * (x - x3) - (x2 - x3) * (y - y3)) / det;
                float u2 = ((x1 - x3) * (y - y3) - (y1 - y3) * (x - x3)) / det;
                float u3 = 1.0f - u1 - u2;
                if (u1 < 0 || u2 < 0 || u3 < 0) {
                    for (int l = 0; l < scale; l++) {
                        for (int k = 0; k < scale; k++) {
                            frame[(int)(y*scale + l) * (W*scale) + (int)x*scale + k] = (rgb){0, 0, 0};
                        }
                    }
                    continue;
                }
                clr_p = defRGB(u1 * clr_1.r + u2 * clr_2.r + u3 * clr_3.r,
                               u1 * clr_1.g + u2 * clr_2.g + u3 * clr_3.g,
                               u1 * clr_1.b + u2 * clr_2.b + u3 * clr_3.b);

                for (int l = 0; l < scale; l++) {
                    for (int k = 0; k < scale; k++) {
                        frame[(int)(y*scale + l) * (W*scale) + (int)x*scale + k] = clr_p;
                    }
                }
            }
        }
        // new file.ppm
        snprintf(buffer_file_name, sizeof(buffer_file_name),
                 "%s/animate_triangle%03d.ppm", path, i);
        bool rdr = render(buffer_file_name, W * scale, H * scale, frame);
        if (rdr == false) {

            return false;
        }
    }
    free(frame);
    return true;
}

int main(int argc, char **argv) {
    bool gif_mode = false;
    const int W = 80;
    const int H = 50;
    float radius = 70;

    // base RGB value
    /* rgb clr_1 = defRGB(255, 0, 0); */
    /* rgb clr_2 = defRGB(0, 255, 0); */
    /* rgb clr_3 = defRGB(0, 0, 255); */

    rgb clr_1 = defRGB(198, 77 , 20 );
    rgb clr_2 = defRGB(90 , 14 , 65 );
    rgb clr_3 = defRGB(93 , 197, 235);
    
    if (argc > 1 && strcmp(argv[1],"--gif") == 0){
        info_gif info = (info_gif){
            .path = "./frames",
            .W = W,
            .H = H,
            .scale = 9,
            .radius = radius,
            .start_angle = 0.0f,
            .n_frame = 120,
            .clr_1 = clr_1,
            .clr_2 = clr_2,
            .clr_3 = clr_3,
        };
        render_img_triangle(info);
        gif_mode = true;
    }

    if (radius > fmin((float)W / 4, (float)H / 2)) {
        radius = fmin((float)W / 4, (float)H / 2);
    }
    float angle = 0; //[rad]
    rgb colorP;

    while (!gif_mode) {
        // the 2 there is to compensate the width/height ratio¬ of char
        float x1 = cosf(angle + 2 * M_PI / 3 * 0) * radius * 2 + (float)W / 2;
        float y1 = sinf(angle + 2 * M_PI / 3 * 0) * radius * 1 + (float)H / 2;
        float x2 = cosf(angle + 2 * M_PI / 3 * 1) * radius * 2 + (float)W / 2;
        float y2 = sinf(angle + 2 * M_PI / 3 * 1) * radius * 1 + (float)H / 2;
        float x3 = cosf(angle + 2 * M_PI / 3 * 2) * radius * 2 + (float)W / 2;
        float y3 = sinf(angle + 2 * M_PI / 3 * 2) * radius * 1 + (float)H / 2;

        angle += 0.025;

        // très bourrin mais ça suffit
        for (float y = 0; y < H; y++) {
            for (float x = 0; x < W; x++) {
                float det = ((x1 - x3) * (y2 - y3) - (x2 - x3) * (y1 - y3));
                float u1 = ((y2 - y3) * (x - x3) - (x2 - x3) * (y - y3)) / det;
                float u2 = ((x1 - x3) * (y - y3) - (y1 - y3) * (x - x3)) / det;
                float u3 = 1.0f - u1 - u2;
                if (u1 < 0 || u2 < 0 || u3 < 0) {
                    printf(" ");
                    continue;
                }
                colorP = defRGB(u1 * clr_1.r + u2 * clr_2.r + u3 * clr_3.r,
                                u1 * clr_1.g + u2 * clr_2.g + u3 * clr_3.g,
                                u1 * clr_1.b + u2 * clr_2.b + u3 * clr_3.b);
                printf(head "█" tail, ArgRGB(colorP));
            }
            printf("\n" tail);
        }

        printf("\033[%dD" tail, W);
        printf("\033[%dA" tail, H);
        usleep(30 * 1000);
    }
    return 0;
}
