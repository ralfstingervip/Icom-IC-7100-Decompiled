; ============================================================================
; Function: sub_FFF68CCA
; Address:  0xFFF68CCA - 0xFFF68CE0 (size=22 bytes, chunks=1)
; Callers (7):
;   <- 0xFFF0BBDB (sub_FFF0BBB4) [Code_Near_Call]
;   <- 0xFFF0C905 (sub_FFF0C852) [Code_Near_Call]
;   <- 0xFFF24449 (sub_FFF243AA) [Code_Near_Call]
;   <- 0xFFF244BC (sub_FFF244AA) [Code_Near_Call]
;   <- 0xFFF24554 (sub_FFF24545) [Code_Near_Call]
;   <- 0xFFF43873 (sub_FFF43863) [Code_Near_Call]
;   <- 0xFFF4396B (sub_FFF4394F) [Code_Near_Call]
; ============================================================================

sub_FFF68CCA:
  ; XREF IN: 0xFFF0BBDB(Code_Near_Call), 0xFFF0C905(Code_Near_Call), 0xFFF24449(Code_Near_Call), 0xFFF244BC(Code_Near_Call), 0xFFF24554(Code_Near_Call), 0xFFF43873(Code_Near_Call), 0xFFF4396B(Code_Near_Call)
  FFF68CCA  FB52C1CFF9FF      mov.l   #unk_FFF9CFC1, r5  ; XREF OUT: 0xFFF9CFC1:unk_FFF9CFC1
  FFF68CD0  FB32581C0100      mov.l   #byte_11C58, r3  ; XREF OUT: 0x00011C58:byte_11C58
  FFF68CD6  4835              add     [r3], r5
  FFF68CD8  F456              btst    #6, [r5].b
  FFF68CDA  FCDB52            scgeu.l r5
  FFF68CDD  EF51              mov.l   r5, r1
  FFF68CDF  02                rts
