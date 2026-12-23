; ============================================================================
; Function: sub_FFF387EC
; Address:  0xFFF387EC - 0xFFF387FF (size=19 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF373DE (sub_FFF373DE) [Code_Near_Call]
;   -> 0xFFF10F6D (sub_FFF10F6D) [Code_Near_Jump]
; ============================================================================

sub_FFF387EC:
  ; XREF IN: 0xFFF38803(Data_Offset)
  FFF387EC  39F2EB            bsr.w   sub_FFF373DE  ; XREF OUT: 0xFFF373DE:sub_FFF373DE
  FFF387EF  6603              mov.l   #0, r3
  FFF387F1  FB224046F3FF      mov.l   #sub_FFF34640, r2  ; XREF OUT: 0xFFF34640:sub_FFF34640
  FFF387F7  EF34              mov.l   r3, r4
  FFF387F9  66A1              mov.l   #0Ah, r1
  FFF387FB  047287FD          bra.a   sub_FFF10F6D  ; XREF OUT: 0xFFF10F6D:sub_FFF10F6D
