; ============================================================================
; Function: sub_FFF56A9E
; Address:  0xFFF56A9E - 0xFFF56AA6 (size=56 bytes, chunks=2)
; Callers (2):
;   <- 0xFFF56AAC (sub_FFF56AA6) [Code_Near_Jump]
;   <- 0xFFF56B03 (sub_FFF56AAE) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF56ED0 (sub_FFF56ED0) [Code_Near_Call]
;   -> 0xFFF56EFB (sub_FFF56EFB) [Code_Near_Call]
;   -> 0xFFF7B5FB (sub_FFF7B5FB) [Code_Near_Call]
; Strings referenced (1):
;   0xFFF9EF3C: '        '
; ============================================================================

; --- Chunk 0xFFF56A9E..0xFFF56AA6 ---
sub_FFF56A9E:
  ; XREF IN: 0xFFF56B03(Code_Near_Call)
  FFF56A9E  EF12              mov.l   r1, r2
  FFF56AA0  6601              mov.l   #0, r1
  FFF56AA2  5B22              movu.b  r2, r2
  FFF56AA4  2ECA              bra.b   loc_FFF56A6E  ; XREF OUT: 0xFFF56A6E:loc_FFF56A6E
; --- Chunk 0xFFF56A6E..0xFFF56A9E ---
loc_FFF56A6E:
  ; XREF IN: 0xFFF56AA4(Code_Near_Jump), 0xFFF56AAC(Code_Near_Jump)
  FFF56A6E  7EA6              push.l  r6
  FFF56A70  6080              sub     #8, sp
  FFF56A72  5B11              movu.b  r1, r1
  FFF56A74  5B22              movu.b  r2, r2
  FFF56A76  6606              mov.l   #0, r6
  FFF56A78  6101              cmp     #0, r1
  FFF56A7A  1F                bne.s   loc_FFF56A81  ; XREF OUT: 0xFFF56A81:loc_FFF56A81
  FFF56A7B  EF01              mov.l   sp, r1
  FFF56A7D  395304            bsr.w   sub_FFF56ED0  ; XREF OUT: 0xFFF56ED0:sub_FFF56ED0
  FFF56A80  0E                bra.s   loc_FFF56A86  ; XREF OUT: 0xFFF56A86:loc_FFF56A86
loc_FFF56A81:
  ; XREF IN: 0xFFF56A7A(Code_Near_Jump)
  FFF56A81  EF01              mov.l   sp, r1
  FFF56A83  397804            bsr.w   sub_FFF56EFB  ; XREF OUT: 0xFFF56EFB:sub_FFF56EFB
loc_FFF56A86:
  ; XREF IN: 0xFFF56A80(Code_Near_Jump)
  FFF56A86  FB223CEFF9FF      mov.l   #asc_FFF9EF3C, r2; "        "  ; XREF OUT: 0xFFF9EF3C:asc_FFF9EF3C
  FFF56A8C  EF01              mov.l   sp, r1
  FFF56A8E  6683              mov.l   #8, r3
  FFF56A90  056B4B02          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF56A94  6101              cmp     #0, r1
  FFF56A96  1B                bne.s   loc_FFF56A99  ; XREF OUT: 0xFFF56A99:loc_FFF56A99
  FFF56A97  6616              mov.l   #1, r6
loc_FFF56A99:
  ; XREF IN: 0xFFF56A96(Code_Near_Jump)
  FFF56A99  EF61              mov.l   r6, r1
  FFF56A9B  3F6603            rtsd    #0Ch, r6-r6
