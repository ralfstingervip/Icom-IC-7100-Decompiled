; ============================================================================
; Function: sub_FFF0D4A6
; Address:  0xFFF0D4A6 - 0xFFF0D4AC (size=93 bytes, chunks=2)
; Callers (1):
;   <- 0xFFF0D556 (sub_FFF0D4F9) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF175AE (sub_FFF175AE) [Code_Near_Call]
;   -> 0xFFF3FBCE (sub_FFF3FBCE) [Code_Near_Call]
;   -> 0xFFF1754D (sub_FFF1754D) [Code_Near_Call]
; ============================================================================

; --- Chunk 0xFFF0D4A6..0xFFF0D4AC ---
sub_FFF0D4A6:
  ; XREF IN: 0xFFF0D556(Code_Near_Call)
  FFF0D4A6  5B11              movu.b  r1, r1
  FFF0D4A8  04452703          bra.a   loc_FFF3FBED  ; XREF OUT: 0xFFF3FBED:loc_FFF3FBED
; --- Chunk 0xFFF3FBED..0xFFF3FC44 ---
loc_FFF3FBED:
  ; XREF IN: 0xFFF0D4A8(Code_Near_Jump)
  FFF3FBED  6E6A              pushm   r6-r10
  FFF3FBEF  6080              sub     #8, sp
  FFF3FBF1  6607              mov.l   #0, r7
  FFF3FBF3  737F35C601        add     #1C635h, r7, r15
  FFF3FBF8  E70F01            mov.l   r15, 1Ch+var_18[sp]
  FFF3FBFB  EF16              mov.l   r1, r6
  FFF3FBFD  FBA2C3890000      mov.l   #byte_89C3, r10  ; XREF OUT: 0x000089C3:byte_89C3
  FFF3FC03  66B9              mov.l   #0Bh, r9
loc_FFF3FC05:
  ; XREF IN: 0xFFF3FC3F(Code_Near_Jump)
  FFF3FC05  ED0801            mov.l   1Ch+var_18[sp], r8
  FFF3FC08  754324            mov.l   #24h, r3 ; '$'
  FFF3FC0B  4B78              add     r7, r8
  FFF3FC0D  6008              sub     #0, r8
  FFF3FC0F  EF81              mov.l   r8, r1
  FFF3FC11  EFA2              mov.l   r10, r2
  FFF3FC13  059B79FD          bsr.a   sub_FFF175AE  ; XREF OUT: 0xFFF175AE:sub_FFF175AE
  FFF3FC17  F80400            mov.b   #0, 1Ch+var_1C[sp]
  FFF3FC1A  5B62              movu.b  r6, r2
  FFF3FC1C  EFA1              mov.l   r10, r1
  FFF3FC1E  EF03              mov.l   sp, r3
  FFF3FC20  39AEFF            bsr.w   sub_FFF3FBCE  ; XREF OUT: 0xFFF3FBCE:sub_FFF3FBCE
  FFF3FC23  5805              movu.b  1Ch+var_1C[sp], r5
  FFF3FC25  EF16              mov.l   r1, r6
  FFF3FC27  6105              cmp     #0, r5
  FFF3FC29  200F              beq.b   loc_FFF3FC38  ; XREF OUT: 0xFFF3FC38:loc_FFF3FC38
  FFF3FC2B  EF81              mov.l   r8, r1
  FFF3FC2D  754324            mov.l   #24h, r3 ; '$'
  FFF3FC30  EFA2              mov.l   r10, r2
  FFF3FC32  051B79FD          bsr.a   sub_FFF1754D  ; XREF OUT: 0xFFF1754D:sub_FFF1754D
  FFF3FC36  6616              mov.l   #1, r6
loc_FFF3FC38:
  ; XREF IN: 0xFFF3FC29(Code_Near_Jump)
  FFF3FC38  717724            add     #24h, r7, r7 ; '$'
  FFF3FC3B  EF61              mov.l   r6, r1
  FFF3FC3D  6019              sub     #1, r9
  FFF3FC3F  21C6              bne.b   loc_FFF3FC05  ; XREF OUT: 0xFFF3FC05:loc_FFF3FC05
  FFF3FC41  3F6A07            rtsd    #1Ch, r6-r10
