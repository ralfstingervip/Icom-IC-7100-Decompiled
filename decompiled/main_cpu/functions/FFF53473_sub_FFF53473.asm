; ============================================================================
; Function: sub_FFF53473
; Address:  0xFFF53473 - 0xFFF534B4 (size=65 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF53068 (sub_FFF53046) [Code_Near_Call]
;   <- 0xFFF53085 (sub_FFF53078) [Code_Near_Call]
;   <- 0xFFF53287 (sub_FFF53238) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF53526 (sub_FFF53526) [Code_Near_Call]
; ============================================================================

sub_FFF53473:
  ; XREF IN: 0xFFF53068(Code_Near_Call), 0xFFF53085(Code_Near_Call), 0xFFF53287(Code_Near_Call)
  FFF53473  6E6A              pushm   r6-r10
  FFF53475  EF19              mov.l   r1, r9
  FFF53477  6607              mov.l   #0, r7
  FFF53479  5B2A              movu.b  r2, r10
loc_FFF5347B:
  ; XREF IN: 0xFFF534AF(Code_Near_Jump)
  FFF5347B  6606              mov.l   #0, r6
  FFF5347D  6608              mov.l   #0, r8
loc_FFF5347F:
  ; XREF IN: 0xFFF534A9(Code_Near_Jump)
  FFF5347F  5F77              movu.w  r7, r7
  FFF53481  FB3262EB0000      mov.l   #byte_EB62, r3  ; XREF OUT: 0x0000EB62:byte_EB62
  FFF53487  453786            cmp     86h[r3], r7
  FFF5348A  290A              blt.b   loc_FFF53494  ; XREF OUT: 0xFFF53494:loc_FFF53494
  FFF5348C  7545FF            mov.l   #-1, r5
  FFF5348F  FE0695            mov.b   r5, [r6, r9]
  FFF53492  2E0D              bra.b   loc_FFF5349F  ; XREF OUT: 0xFFF5349F:loc_FFF5349F
loc_FFF53494:
  ; XREF IN: 0xFFF5348A(Code_Near_Jump)
  FFF53494  5B71              movu.b  r7, r1
  FFF53496  399000            bsr.w   sub_FFF53526  ; XREF OUT: 0xFFF53526:sub_FFF53526
  FFF53499  6101              cmp     #0, r1
  FFF5349B  12                beq.s   loc_FFF534A5  ; XREF OUT: 0xFFF534A5:loc_FFF534A5
  FFF5349C  FE0697            mov.b   r7, [r6, r9]
loc_FFF5349F:
  ; XREF IN: 0xFFF53492(Code_Near_Jump)
  FFF5349F  6216              add     #1, r6
  FFF534A1  5B66              movu.b  r6, r6
  FFF534A3  EF68              mov.l   r6, r8
loc_FFF534A5:
  ; XREF IN: 0xFFF5349B(Code_Near_Jump)
  FFF534A5  6217              add     #1, r7
  FFF534A7  6148              cmp     #4, r8
  FFF534A9  29D6              blt.b   loc_FFF5347F  ; XREF OUT: 0xFFF5347F:loc_FFF5347F
  FFF534AB  5F77              movu.w  r7, r7
  FFF534AD  47A7              cmp     r10, r7
  FFF534AF  2BCC              ble.b   loc_FFF5347B  ; XREF OUT: 0xFFF5347B:loc_FFF5347B
  FFF534B1  3F6A05            rtsd    #14h, r6-r10
