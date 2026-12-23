; ============================================================================
; Function: sub_FFF10F04
; Address:  0xFFF10F04 - 0xFFF10F1C (size=24 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF108F8 (sub_FFF107BA) [Code_Near_Call]
;   <- 0xFFF1E47E (sub_FFF1E125) [Code_Near_Call]
; ============================================================================

sub_FFF10F04:
  ; XREF IN: 0xFFF108F8(Code_Near_Call), 0xFFF1E47E(Code_Near_Call)
  FFF10F04  FB4210040000      mov.l   #byte_410, r4  ; XREF OUT: 0x00000410:byte_410
  FFF10F0A  5843              movu.b  [r4], r3
  FFF10F0C  FB52DCDEF7FF      mov.l   #unk_FFF7DEDC, r5  ; XREF OUT: 0xFFF7DEDC:unk_FFF7DEDC
  FFF10F12  6C43              shll    #4, r3
  FFF10F14  4B35              add     r3, r5
  FFF10F16  F454              btst    #4, [r5].b
  FFF10F18  FCDB12            scgeu.l r1
  FFF10F1B  02                rts
