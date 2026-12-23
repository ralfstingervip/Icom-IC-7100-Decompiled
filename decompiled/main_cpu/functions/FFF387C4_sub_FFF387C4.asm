; ============================================================================
; Function: sub_FFF387C4
; Address:  0xFFF387C4 - 0xFFF387D7 (size=19 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF373DE (sub_FFF373DE) [Code_Near_Call]
;   -> 0xFFF10F6D (sub_FFF10F6D) [Code_Near_Jump]
; ============================================================================

sub_FFF387C4:
  ; XREF IN: 0xFFF387DB(Data_Offset)
  FFF387C4  391AEC            bsr.w   sub_FFF373DE  ; XREF OUT: 0xFFF373DE:sub_FFF373DE
  FFF387C7  6603              mov.l   #0, r3
  FFF387C9  FB221A46F3FF      mov.l   #sub_FFF3461A, r2  ; XREF OUT: 0xFFF3461A:sub_FFF3461A
  FFF387CF  EF34              mov.l   r3, r4
  FFF387D1  6691              mov.l   #9, r1
  FFF387D3  049A87FD          bra.a   sub_FFF10F6D  ; XREF OUT: 0xFFF10F6D:sub_FFF10F6D
