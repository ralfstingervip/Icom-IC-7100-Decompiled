; ============================================================================
; Function: sub_FFF3879C
; Address:  0xFFF3879C - 0xFFF387AF (size=19 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF373DE (sub_FFF373DE) [Code_Near_Call]
;   -> 0xFFF10F6D (sub_FFF10F6D) [Code_Near_Jump]
; ============================================================================

sub_FFF3879C:
  ; XREF IN: 0xFFF387B3(Data_Offset)
  FFF3879C  3942EC            bsr.w   sub_FFF373DE  ; XREF OUT: 0xFFF373DE:sub_FFF373DE
  FFF3879F  6603              mov.l   #0, r3
  FFF387A1  FB228C87F3FF      mov.l   #sub_FFF3878C, r2  ; XREF OUT: 0xFFF3878C:sub_FFF3878C
  FFF387A7  EF34              mov.l   r3, r4
  FFF387A9  6681              mov.l   #8, r1
  FFF387AB  04C287FD          bra.a   sub_FFF10F6D  ; XREF OUT: 0xFFF10F6D:sub_FFF10F6D
