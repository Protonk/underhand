/* Now for something completely different. See README.md for the build. */
#include <complex.h>
#include <fenv.h>
#include <math.h>
#include <stdio.h>

#pragma STDC FENV_ACCESS ON

static int check(const char *addend, double complex z, double complex sum,
                 int lower)
{
    double complex root = csqrt(sum);
    int ok = sum == z && !!signbit(cimag(sum)) == lower &&
             creal(root) == 0 && cimag(root) == (lower ? -1.0 : 1.0);
    printf("  (-1,%+g) + %-12s -> (%+g,%+g)  root (%+g,%+g)%s\n",
           cimag(z), addend, creal(sum), cimag(sum), creal(root), cimag(root),
           ok ? "" : "  UNEXPECTED");
    return !ok;
}

int main(void)
{
    volatile double plus = +0.0, minus = -0.0;
    const int mode[] = {FE_TONEAREST, FE_DOWNWARD};
    const char *name[] = {"nearest", "downward"};
    int failed = 0;
    for (int make = 0; make < 2; ++make) {
        if (fesetround(mode[make])) return 2;
        volatile double chosen = -(plus + minus);
        for (int use = 0; use < 2; ++use) {
            if (fesetround(mode[use])) return 2;
            printf("Choose %+g under %s, add under %s\n",
                   chosen, name[make], name[use]);
            for (int side = 0; side < 2; ++side) {
                double complex z = CMPLX(-1.0, side ? minus : plus);
                if (make == use) {
                    failed |= check("real +0", z, z + plus, side);
                    failed |= check("(+0,+0)", z, z + CMPLX(plus, plus), side && use);
                    failed |= check("(+0,-0)", z, z + CMPLX(plus, minus), side || use);
                }
                /* Changing modes sends both inputs to the same bank. */
                failed |= check("chosen zero", z, z + CMPLX(plus, chosen),
                                make == use ? side : use);
            }
        }
    }
    return failed;
}
