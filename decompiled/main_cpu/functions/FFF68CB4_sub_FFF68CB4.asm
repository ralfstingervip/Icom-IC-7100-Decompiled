; ============================================================================
; Function: sub_FFF68CB4
; Address:  0xFFF68CB4 - 0xFFF68CCA (size=22 bytes, chunks=1)
; Callers (7):
;   <- 0xFFF0BBB8 (sub_FFF0BBB4) [Code_Near_Call]
;   <- 0xFFF0F59A (sub_FFF0F487) [Code_Near_Call]
;   <- 0xFFF1EAFE (sub_FFF1E125) [Code_Near_Call]
;   <- 0xFFF21B63 (sub_FFF21A70) [Code_Near_Call]
;   <- 0xFFF41BAC (sub_FFF4184B) [Code_Near_Call]
;   <- 0xFFF41C76 (sub_FFF4184B) [Code_Near_Call]
;   <- 0xFFF663F0 (sub_FFF6637D) [Code_Near_Call]
; ============================================================================

sub_FFF68CB4:
  ; XREF IN: 0xFFF0BBB8(Code_Near_Call), 0xFFF0F59A(Code_Near_Call), 0xFFF1EAFE(Code_Near_Call), 0xFFF21B63(Code_Near_Call), 0xFFF41BAC(Code_Near_Call), 0xFFF41C76(Code_Near_Call), 0xFFF663F0(Code_Near_Call)
  FFF68CB4  FB52C1CFF9FF      mov.l   #unk_FFF9CFC1, r5  ; XREF OUT: 0xFFF9CFC1:unk_FFF9CFC1
  FFF68CBA  FB32581C0100      mov.l   #byte_11C58, r3  ; XREF OUT: 0x00011C58:byte_11C58
  FFF68CC0  4835              add     [r3], r5
  FFF68CC2  F457              btst    #7, [r5].b
  FFF68CC4  FCDB52            scgeu.l r5
  FFF68CC7  EF51              mov.l   r5, r1
  FFF68CC9  02                rts
