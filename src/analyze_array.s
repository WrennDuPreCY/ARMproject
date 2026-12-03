// x0=array, x1=length, x2=48-byte results; calls both helpers for each element.
.text
.global analyze_array
.type analyze_array, %function
analyze_array:
    stp x19, x20, [sp, #-80]!
    stp x21, x22, [sp, #16]
    stp x23, x24, [sp, #32]
    stp x25, x26, [sp, #48]
    stp x27, x30, [sp, #64]

    mov x19, x0
    mov x20, x1
    mov x21, x2
    mov x22, xzr
    mov x23, xzr
    mov x24, xzr
    mov x25, xzr
    mov x26, xzr

    str xzr, [x21, #0]
    str xzr, [x21, #8]
    str xzr, [x21, #16]
    str xzr, [x21, #24]
    str xzr, [x21, #32]
    str xzr, [x21, #40]

    cmp x20, #0
    b.eq analyze_done

    ldr x27, [x19]
    str x27, [x21, #0]
    str x27, [x21, #8]
    mov x23, xzr
    mov x22, xzr

analyze_loop:
    cmp x22, x20
    b.ge analyze_done

    ldr x27, [x19, x22, lsl #3]
    add x23, x23, x27
    mov x0, x27
    bl classify_value
    cmp x0, #-1
    b.eq count_negative
    cmp x0, #1
    b.eq count_positive
    add x26, x26, #1
    b call_min_max

count_negative:
    add x25, x25, #1
    b call_min_max

count_positive:
    add x24, x24, #1

call_min_max:
    mov x0, x27
    mov x1, x21
    bl update_min_max
    add x22, x22, #1
    b analyze_loop

analyze_done:
    str x23, [x21, #16]
    str x24, [x21, #24]
    str x25, [x21, #32]
    str x26, [x21, #40]

    ldp x21, x22, [sp, #16]
    ldp x23, x24, [sp, #32]
    ldp x25, x26, [sp, #48]
    ldp x27, x30, [sp, #64]
    ldp x19, x20, [sp], #80
    ret
.size analyze_array, .-analyze_array
.section .note.GNU-stack,"",@progbits
