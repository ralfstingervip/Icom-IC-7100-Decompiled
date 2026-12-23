; ============================================================================
; Function: sub_FFF1C739
; Address:  0xFFF1C739 - 0xFFF1C74E (size=21 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF1B918 (sub_FFF1B771) [Code_Near_Call]
;   <- 0xFFF1BAC1 (sub_FFF1B9B1) [Code_Near_Call]
; Callees (5):
;   -> 0xFFF1D501 (sub_FFF1D501) [Code_Near_Call]
;   -> 0xFFF1C774 (sub_FFF1C774) [Code_Near_Call]
;   -> 0xFFF1443A (sub_FFF1443A) [Code_Near_Call]
;   -> 0xFFF182B7 (sub_FFF182B7) [Code_Near_Call]
;   -> 0xFFF1D4BD (sub_FFF1D4BD) [Code_Near_Jump]
; ============================================================================

sub_FFF1C739:
  ; XREF IN: 0xFFF1B918(Code_Near_Call), 0xFFF1BAC1(Code_Near_Call)
  FFF1C739  39C80D            bsr.w   sub_FFF1D501  ; XREF OUT: 0xFFF1D501:sub_FFF1D501
  FFF1C73C  6612              mov.l   #1, r2
  FFF1C73E  EF21              mov.l   r2, r1
  FFF1C740  393400            bsr.w   sub_FFF1C774  ; XREF OUT: 0xFFF1C774:sub_FFF1C774
  FFF1C743  05F77CFF          bsr.a   sub_FFF1443A  ; XREF OUT: 0xFFF1443A:sub_FFF1443A
  FFF1C747  0570BBFF          bsr.a   sub_FFF182B7  ; XREF OUT: 0xFFF182B7:sub_FFF182B7
  FFF1C74B  38720D            bra.w   sub_FFF1D4BD  ; XREF OUT: 0xFFF1D4BD:sub_FFF1D4BD
