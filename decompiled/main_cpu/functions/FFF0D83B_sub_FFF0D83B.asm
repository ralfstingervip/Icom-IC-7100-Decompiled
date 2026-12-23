; ============================================================================
; Function: sub_FFF0D83B
; Address:  0xFFF0D83B - 0xFFF0D89D (size=98 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF6A7AC (sub_FFF6A2BA) [Code_Near_Call]
; Callees (6):
;   -> 0xFFF66283 (sub_FFF66283) [Code_Near_Call]
;   -> 0xFFF6F249 (sub_FFF6F249) [Code_Near_Call]
;   -> 0xFFF6F253 (sub_FFF6F253) [Code_Near_Call]
;   -> 0xFFF6D9C0 (sub_FFF6D9C0) [Code_Near_Call]
;   -> 0xFFF7023B (sub_FFF7023B) [Code_Near_Call]
;   -> 0xFFF6BC1D (sub_FFF6BC1D) [Code_Near_Call]
; ============================================================================

sub_FFF0D83B:
  ; XREF IN: 0xFFF6A7AC(Code_Near_Call)
  FFF0D83B  FB32708B0000      mov.l   #byte_8B70, r3  ; XREF OUT: 0x00008B70:byte_8B70
  FFF0D841  5835              movu.b  [r3], r5
  FFF0D843  6105              cmp     #0, r5
  FFF0D845  2157              bne.b   loc_FFF0D89C  ; XREF OUT: 0xFFF0D89C:loc_FFF0D89C
  FFF0D847  FB426F8B0000      mov.l   #byte_8B6F, r4  ; XREF OUT: 0x00008B6F:byte_8B6F
  FFF0D84D  6612              mov.l   #1, r2
  FFF0D84F  F84402            mov.b   #2, [r4]
  FFF0D852  FB5274030000      mov.l   #byte_374, r5  ; XREF OUT: 0x00000374:byte_374
  FFF0D858  EF21              mov.l   r2, r1
  FFF0D85A  F15A12            bclr    #2, 12h[r5].b
  FFF0D85D  05268A05          bsr.a   sub_FFF66283  ; XREF OUT: 0xFFF66283:sub_FFF66283
  FFF0D861  05E81906          bsr.a   sub_FFF6F249  ; XREF OUT: 0xFFF6F249:sub_FFF6F249
  FFF0D865  6601              mov.l   #0, r1
  FFF0D867  05EC1906          bsr.a   sub_FFF6F253  ; XREF OUT: 0xFFF6F253:sub_FFF6F253
  FFF0D86B  6601              mov.l   #0, r1
  FFF0D86D  05530106          bsr.a   sub_FFF6D9C0  ; XREF OUT: 0xFFF6D9C0:sub_FFF6D9C0
  FFF0D871  05CA2906          bsr.a   sub_FFF7023B  ; XREF OUT: 0xFFF7023B:sub_FFF7023B
  FFF0D875  05A8E305          bsr.a   sub_FFF6BC1D  ; XREF OUT: 0xFFF6BC1D:sub_FFF6BC1D
  FFF0D879  6605              mov.l   #0, r5
  FFF0D87B  FB42718B0000      mov.l   #byte_8B71, r4  ; XREF OUT: 0x00008B71:byte_8B71
  FFF0D881  C345              mov.b   r5, [r4]
  FFF0D883  FB42728B0000      mov.l   #byte_8B72, r4  ; XREF OUT: 0x00008B72:byte_8B72
  FFF0D889  C345              mov.b   r5, [r4]
  FFF0D88B  FB42738B0000      mov.l   #byte_8B73, r4  ; XREF OUT: 0x00008B73:byte_8B73
  FFF0D891  FB32708B0000      mov.l   #byte_8B70, r3  ; XREF OUT: 0x00008B70:byte_8B70
  FFF0D897  C345              mov.b   r5, [r4]
  FFF0D899  F83409            mov.b   #9, [r3]
loc_FFF0D89C:
  ; XREF IN: 0xFFF0D845(Code_Near_Jump)
  FFF0D89C  02                rts
