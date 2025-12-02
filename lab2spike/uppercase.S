        .section .data
input_string:   .asciz "What is the hairiest side of a horse? The outside"

        # tohost/fromhost are data locations used by Spike
        .align 8
tohost: .byte 0
        .align 8
fromhost: .byte 0

        
        .section .text
        .globl _start
_start:
        # Load the address of the input string into a0
        la a0, input_string

        # Your code here!
	# --- START OF YOUR CODE ---
loop:
        lb      t0, 0(a0)       # Load the byte at address a0 into t0
        beq     t0, zero, end_program # If t0 is 0 (null terminator), we are done

        li      t1, 97          # Load ASCII 'a' into t1
        blt     t0, t1, next_char # If char < 'a', it's not lowercase, skip

        li      t1, 122         # Load ASCII 'z' into t1
        bgt     t0, t1, next_char # If char > 'z', it's not lowercase, skip

        addi    t0, t0, -32     # Convert to uppercase (ASCII value - 32)
        sb      t0, 0(a0)       # Store the modified byte back to memory

next_char:
        addi    a0, a0, 1       # Increment the memory pointer to the next char
        j       loop            # Jump back to start of loop
        # --- END OF YOUR CODE ---        

end_program:
        # jump here when you're done
        j end_program

