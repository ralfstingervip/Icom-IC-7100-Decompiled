; ============================================================================
; Function: sub_FFF341BC
; Address:  0xFFF341BC - 0xFFF341E8 (size=44 bytes, chunks=1)
; Callees (4):
;   -> 0xFFF3E934 (sub_FFF3E934) [Code_Near_Call]
;   -> 0xFFF3EA12 (sub_FFF3EA12) [Code_Near_Call]
;   -> 0xFFF3EEFF (sub_FFF3EEFF) [Code_Near_Call]
;   -> 0xFFF3BF6F (sub_FFF3BF6F) [Code_Near_Call]
; ============================================================================

sub_FFF341BC:
  ; XREF IN: 0xFFF7FC84(Data_Offset)
  FFF341BC  6080              sub     #8, sp
  FFF341BE  FB222BEDF9FF      mov.l   #unk_FFF9ED2B, r2  ; XREF OUT: 0xFFF9ED2B:unk_FFF9ED2B
  FFF341C4  EF01              mov.l   sp, r1
  FFF341C6  6673              mov.l   #7, r3
  FFF341C8  7F8F              smovf
  FFF341CA  056AA700          bsr.a   sub_FFF3E934  ; XREF OUT: 0xFFF3E934:sub_FFF3E934
  FFF341CE  0544A800          bsr.a   sub_FFF3EA12  ; XREF OUT: 0xFFF3EA12:sub_FFF3EA12
  FFF341D2  FB12D0D50000      mov.l   #byte_D5D0, r1  ; XREF OUT: 0x0000D5D0:byte_D5D0
  FFF341D8  EF02              mov.l   sp, r2
  FFF341DA  6673              mov.l   #7, r3
  FFF341DC  7F8F              smovf
  FFF341DE  0521AD00          bsr.a   sub_FFF3EEFF  ; XREF OUT: 0xFFF3EEFF:sub_FFF3EEFF
  FFF341E2  058D7D00          bsr.a   sub_FFF3BF6F  ; XREF OUT: 0xFFF3BF6F:sub_FFF3BF6F
  FFF341E6  6702              rtsd    #2
