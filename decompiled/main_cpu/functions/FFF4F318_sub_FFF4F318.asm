; ============================================================================
; Function: sub_FFF4F318
; Address:  0xFFF4F318 - 0xFFF4F32F (size=23 bytes, chunks=1)
; Callers (4):
;   <- 0xFFF35EAB (sub_FFF35D9B) [Code_Near_Call]
;   <- 0xFFF41BE2 (sub_FFF4184B) [Code_Near_Call]
;   <- 0xFFF4DDCA (sub_FFF4DD8B) [Code_Near_Call]
;   <- 0xFFF66030 (sub_FFF65FF8) [Code_Near_Call]
; ============================================================================

sub_FFF4F318:
  ; XREF IN: 0xFFF35EAB(Code_Near_Call), 0xFFF41BE2(Code_Near_Call), 0xFFF4DDCA(Code_Near_Call), 0xFFF66030(Code_Near_Call)
  FFF4F318  FB52E1E90000      mov.l   #byte_E9E1, r5  ; XREF OUT: 0x0000E9E1:byte_E9E1
  FFF4F31E  F454              btst    #4, [r5].b
  FFF4F320  200E              beq.b   loc_FFF4F32E  ; XREF OUT: 0xFFF4F32E:loc_FFF4F32E
  FFF4F322  F05C              bclr    #4, [r5].b
  FFF4F324  F05B              bclr    #3, [r5].b
  FFF4F326  FB5218D60000      mov.l   #byte_D618, r5  ; XREF OUT: 0x0000D618:byte_D618
  FFF4F32C  F057              bset    #7, [r5].b
loc_FFF4F32E:
  ; XREF IN: 0xFFF4F320(Code_Near_Jump)
  FFF4F32E  02                rts
