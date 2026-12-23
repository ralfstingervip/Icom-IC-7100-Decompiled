; ============================================================================
; Function: sub_FFF5AF5B
; Address:  0xFFF5AF5B - 0xFFF5AF9E (size=67 bytes, chunks=1)
; Callers (4):
;   <- 0xFFF53715 (sub_FFF53710) [Code_Near_Call]
;   <- 0xFFF53891 (sub_FFF537EE) [Code_Near_Call]
;   <- 0xFFF539F8 (sub_FFF53958) [Code_Near_Call]
;   <- 0xFFF5AE21 (sub_FFF5ACEE) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF57B6D (sub_FFF57B6D) [Code_Near_Call]
; ============================================================================

sub_FFF5AF5B:
  ; XREF IN: 0xFFF53715(Code_Near_Call), 0xFFF53891(Code_Near_Call), 0xFFF539F8(Code_Near_Call), 0xFFF5AE21(Code_Near_Call)
  FFF5AF5B  6E68              pushm   r6-r8
  FFF5AF5D  6080              sub     #8, sp
  FFF5AF5F  6607              mov.l   #0, r7
  FFF5AF61  7548C8            mov.l   #-38h, r8
  FFF5AF64  FB6244CF0000      mov.l   #byte_CF44, r6  ; XREF OUT: 0x0000CF44:byte_CF44
loc_FFF5AF6A:
  ; XREF IN: 0xFFF5AF8F(Code_Near_Jump)
  FFF5AF6A  5865              movu.b  [r6], r5
  FFF5AF6C  7555FF            cmp     #-1, r5
  FFF5AF6F  201C              beq.b   loc_FFF5AF8B  ; XREF OUT: 0xFFF5AF8B:loc_FFF5AF8B
  FFF5AF71  EF54              mov.l   r5, r4
  FFF5AF73  FB22EDEB0000      mov.l   #byte_EBED, r2  ; XREF OUT: 0x0000EBED:byte_EBED
  FFF5AF79  6374              mul     #7, r4
  FFF5AF7B  4B42              add     r4, r2
  FFF5AF7D  EF01              mov.l   sp, r1
  FFF5AF7F  05EECBFF          bsr.a   sub_FFF57B6D  ; XREF OUT: 0xFFF57B6D:sub_FFF57B6D
  FFF5AF83  5805              movu.b  8+var_8[sp], r5
  FFF5AF85  75552F            cmp     #2Fh, r5 ; '/'
  FFF5AF88  13                beq.s   loc_FFF5AF8B  ; XREF OUT: 0xFFF5AF8B:loc_FFF5AF8B
  FFF5AF89  6617              mov.l   #1, r7
loc_FFF5AF8B:
  ; XREF IN: 0xFFF5AF6F(Code_Near_Jump), 0xFFF5AF88(Code_Near_Jump)
  FFF5AF8B  6216              add     #1, r6
  FFF5AF8D  6018              sub     #1, r8
  FFF5AF8F  21DB              bne.b   loc_FFF5AF6A  ; XREF OUT: 0xFFF5AF6A:loc_FFF5AF6A
  FFF5AF91  FB52ECEB0000      mov.l   #byte_EBEC, r5  ; XREF OUT: 0x0000EBEC:byte_EBEC
  FFF5AF97  CB57F605          mov.b   r7, 5F6h[r5]
  FFF5AF9B  3F6805            rtsd    #14h, r6-r8
