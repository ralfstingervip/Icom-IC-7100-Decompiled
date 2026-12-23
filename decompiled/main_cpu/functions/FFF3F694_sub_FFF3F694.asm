; ============================================================================
; Function: sub_FFF3F694
; Address:  0xFFF3F694 - 0xFFF3F6A2 (size=14 bytes, chunks=1)
; Callers (6):
;   <- 0xFFF0E631 (sub_FFF0E62F) [Code_Near_Call]
;   <- 0xFFF1EF41 (sub_FFF1EF3F) [Code_Near_Call]
;   <- 0xFFF25AF2 (sub_FFF25AA8) [Code_Near_Call]
;   <- 0xFFF41CB3 (sub_FFF4184B) [Code_Near_Call]
;   <- 0xFFF425D1 (sub_FFF425CF) [Code_Near_Call]
;   <- 0xFFF42A46 (sub_FFF42A39) [Code_Near_Call]
; ============================================================================

sub_FFF3F694:
  ; XREF IN: 0xFFF0E631(Code_Near_Call), 0xFFF1EF41(Code_Near_Call), 0xFFF25AF2(Code_Near_Call), 0xFFF41CB3(Code_Near_Call), 0xFFF425D1(Code_Near_Call), 0xFFF42A46(Code_Near_Call)
  FFF3F694  FB52BED30000      mov.l   #byte_D3BE, r5  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF3F69A  F457              btst    #7, [r5].b
  FFF3F69C  FCDB52            scgeu.l r5
  FFF3F69F  EF51              mov.l   r5, r1
  FFF3F6A1  02                rts
