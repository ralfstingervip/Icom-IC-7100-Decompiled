; ============================================================================
; Function: sub_FFF4694A
; Address:  0xFFF4694A - 0xFFF469CF (size=133 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF47A76 (sub_FFF47B13) [Code_Near_Call]
;   <- 0xFFF4DC51 (sub_FFF4DC4D) [Code_Near_Call]
; ============================================================================

sub_FFF4694A:
  ; XREF IN: 0xFFF47A76(Code_Near_Call), 0xFFF4DC51(Code_Near_Call)
  FFF4694A  FB12A10B0000      mov.l   #byte_BA1, r1  ; XREF OUT: 0x00000BA1:byte_BA1
  FFF46950  6693              mov.l   #9, r3
  FFF46952  754220            mov.l   #20h, r2 ; ' '
  FFF46955  7F88              sstr.b
  FFF46957  FB12AA0B0000      mov.l   #byte_BAA, r1  ; XREF OUT: 0x00000BAA:byte_BAA
  FFF4695D  6693              mov.l   #9, r3
  FFF4695F  754220            mov.l   #20h, r2 ; ' '
  FFF46962  7F88              sstr.b
  FFF46964  FB12B30B0000      mov.l   #byte_BB3, r1  ; XREF OUT: 0x00000BB3:byte_BB3
  FFF4696A  66A3              mov.l   #0Ah, r3
  FFF4696C  754220            mov.l   #20h, r2 ; ' '
  FFF4696F  7F88              sstr.b
  FFF46971  FB12CC0B0000      mov.l   #byte_BCC, r1  ; XREF OUT: 0x00000BCC:byte_BCC
  FFF46977  75432B            mov.l   #2Bh, r3 ; '+'
  FFF4697A  754220            mov.l   #20h, r2 ; ' '
  FFF4697D  7F88              sstr.b
  FFF4697F  FB12BD0B0000      mov.l   #byte_BBD, r1  ; XREF OUT: 0x00000BBD:byte_BBD
  FFF46985  6623              mov.l   #2, r3
  FFF46987  7542FF            mov.l   #-1, r2
  FFF4698A  7F88              sstr.b
  FFF4698C  FB12BF0B0000      mov.l   #byte_BBF, r1  ; XREF OUT: 0x00000BBF:byte_BBF
  FFF46992  6623              mov.l   #2, r3
  FFF46994  7542FF            mov.l   #-1, r2
  FFF46997  7F88              sstr.b
  FFF46999  FB5EFFFF00        mov.l   #byte_FFFF, r5  ; XREF OUT: 0x0000FFFF:byte_FFFF
  FFF4699E  FB42A00B0000      mov.l   #byte_BA0, r4  ; XREF OUT: 0x00000BA0:byte_BA0
  FFF469A4  944D              mov.w   r5, 22h[r4]
  FFF469A6  94C5              mov.w   r5, 24h[r4]
  FFF469A8  F9420AFFFFFF7F    mov.l   #7FFFFFFFh, 28h[r4]
  FFF469AF  FB12F70B0000      mov.l   #byte_BF7, r1  ; XREF OUT: 0x00000BF7:byte_BF7
  FFF469B5  6643              mov.l   #4, r3
  FFF469B7  7542FF            mov.l   #-1, r2
  FFF469BA  7F88              sstr.b
  FFF469BC  6605              mov.l   #0, r5
  FFF469BE  FB42A00B0000      mov.l   #byte_BA0, r4  ; XREF OUT: 0x00000BA0:byte_BA0
  FFF469C4  C345              mov.b   r5, [r4]
  FFF469C6  FB42D4E60000      mov.l   #byte_E6D4, r4  ; XREF OUT: 0x0000E6D4:byte_E6D4
  FFF469CC  C345              mov.b   r5, [r4]
  FFF469CE  02                rts
