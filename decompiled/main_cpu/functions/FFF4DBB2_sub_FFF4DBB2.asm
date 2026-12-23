; ============================================================================
; Function: sub_FFF4DBB2
; Address:  0xFFF4DBB2 - 0xFFF4DBF6 (size=68 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF37FB5 (sub_FFF37F9A) [Code_Near_Call]
; Callees (8):
;   -> 0xFFF57405 (sub_FFF57405) [Code_Near_Call]
;   -> 0xFFF5741D (sub_FFF5741D) [Code_Near_Call]
;   -> 0xFFF4D22C (sub_FFF4D22C) [Code_Near_Call]
;   -> 0xFFF4D1E9 (sub_FFF4D1E9) [Code_Near_Call]
;   -> 0xFFF57443 (sub_FFF57443) [Code_Near_Call]
;   -> 0xFFF4D28F (sub_FFF4D28F) [Code_Near_Call]
;   -> 0xFFF3EFEA (sub_FFF3EFEA) [Code_Near_Call]
;   -> 0xFFF4DAC9 (sub_FFF4DAC9) [Code_Near_Call]
; ============================================================================

sub_FFF4DBB2:
  ; XREF IN: 0xFFF37FB5(Code_Near_Call), 0xFFF4CC15(Data_Offset)
  FFF4DBB2  6E67              pushm   r6-r7
  FFF4DBB4  5B16              movu.b  r1, r6
  FFF4DBB6  054F9800          bsr.a   sub_FFF57405  ; XREF OUT: 0xFFF57405:sub_FFF57405
  FFF4DBBA  6607              mov.l   #0, r7
  FFF4DBBC  6111              cmp     #1, r1
  FFF4DBBE  19                bne.s   loc_FFF4DBC7  ; XREF OUT: 0xFFF4DBC7:loc_FFF4DBC7
  FFF4DBBF  055E9800          bsr.a   sub_FFF5741D  ; XREF OUT: 0xFFF5741D:sub_FFF5741D
  FFF4DBC3  4761              cmp     r6, r1
  FFF4DBC5  2022              beq.b   loc_FFF4DBE7  ; XREF OUT: 0xFFF4DBE7:loc_FFF4DBE7
loc_FFF4DBC7:
  ; XREF IN: 0xFFF4DBBE(Code_Near_Jump)
  FFF4DBC7  EF61              mov.l   r6, r1
  FFF4DBC9  3963F6            bsr.w   sub_FFF4D22C  ; XREF OUT: 0xFFF4D22C:sub_FFF4D22C
  FFF4DBCC  EF16              mov.l   r1, r6
  FFF4DBCE  7701FFFF00        cmp     #0FFFFh, r1
  FFF4DBD3  201C              beq.b   loc_FFF4DBEF  ; XREF OUT: 0xFFF4DBEF:loc_FFF4DBEF
  FFF4DBD5  6611              mov.l   #1, r1
  FFF4DBD7  3912F6            bsr.w   sub_FFF4D1E9  ; XREF OUT: 0xFFF4D1E9:sub_FFF4D1E9
  FFF4DBDA  EF61              mov.l   r6, r1
  FFF4DBDC  05679800          bsr.a   sub_FFF57443  ; XREF OUT: 0xFFF57443:sub_FFF57443
  FFF4DBE0  39AFF6            bsr.w   sub_FFF4D28F  ; XREF OUT: 0xFFF4D28F:sub_FFF4D28F
  FFF4DBE3  050714FF          bsr.a   sub_FFF3EFEA  ; XREF OUT: 0xFFF3EFEA:sub_FFF3EFEA
loc_FFF4DBE7:
  ; XREF IN: 0xFFF4DBC5(Code_Near_Jump)
  FFF4DBE7  6622              mov.l   #2, r2
  FFF4DBE9  6611              mov.l   #1, r1
  FFF4DBEB  39DEFE            bsr.w   sub_FFF4DAC9  ; XREF OUT: 0xFFF4DAC9:sub_FFF4DAC9
  FFF4DBEE  0B                bra.s   loc_FFF4DBF1  ; XREF OUT: 0xFFF4DBF1:loc_FFF4DBF1
loc_FFF4DBEF:
  ; XREF IN: 0xFFF4DBD3(Code_Near_Jump)
  FFF4DBEF  6617              mov.l   #1, r7
loc_FFF4DBF1:
  ; XREF IN: 0xFFF4DBEE(Code_Near_Jump)
  FFF4DBF1  EF71              mov.l   r7, r1
  FFF4DBF3  3F6702            rtsd    #8, r6-r7
