; ============================================================================
; Function: sub_FFF56F0B
; Address:  0xFFF56F0B - 0xFFF56F36 (size=43 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF56C42 (sub_FFF56BF2) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF1B259 (sub_FFF1B259) [Code_Near_Call]
;   -> 0xFFF57B6D (sub_FFF57B6D) [Code_Near_Jump]
; ============================================================================

sub_FFF56F0B:
  ; XREF IN: 0xFFF56C42(Code_Near_Call)
  FFF56F0B  7EA6              push.l  r6
  FFF56F0D  EF23              mov.l   r2, r3
  FFF56F0F  EF16              mov.l   r1, r6
  FFF56F11  FB12C9F60000      mov.l   #byte_F6C9, r1  ; XREF OUT: 0x0000F6C9:byte_F6C9
  FFF56F17  754232            mov.l   #32h, r2 ; '2'
  FFF56F1A  5B33              movu.b  r3, r3
  FFF56F1C  053D43FC          bsr.a   sub_FFF1B259  ; XREF OUT: 0xFFF1B259:sub_FFF1B259
  FFF56F20  6011              sub     #1, r1
  FFF56F22  5B15              movu.b  r1, r5
  FFF56F24  FB220DF40000      mov.l   #byte_F40D, r2  ; XREF OUT: 0x0000F40D:byte_F40D
  FFF56F2A  6375              mul     #7, r5
  FFF56F2C  4B52              add     r5, r2
  FFF56F2E  EF61              mov.l   r6, r1
  FFF56F30  7EB6              pop     r6
  FFF56F32  043B0C00          bra.a   sub_FFF57B6D  ; XREF OUT: 0xFFF57B6D:sub_FFF57B6D
