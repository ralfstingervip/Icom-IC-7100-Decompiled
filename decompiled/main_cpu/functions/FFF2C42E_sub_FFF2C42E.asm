; ============================================================================
; Function: sub_FFF2C42E
; Address:  0xFFF2C42E - 0xFFF2C44B (size=29 bytes, chunks=1)
; Callers (4):
;   <- 0xFFF1FBAC (sub_FFF1FBA0) [Code_Near_Call]
;   <- 0xFFF31BEF (sub_FFF31B98) [Code_Near_Call]
;   <- 0xFFF325DE (sub_FFF32554) [Code_Near_Call]
;   <- 0xFFF3277E (sub_FFF326D1) [Code_Near_Call]
; ============================================================================

sub_FFF2C42E:
  ; XREF IN: 0xFFF1FBAC(Code_Near_Call), 0xFFF31BEF(Code_Near_Call), 0xFFF325DE(Code_Near_Call), 0xFFF3277E(Code_Near_Call)
  FFF2C42E  5F11              movu.w  r1, r1
  FFF2C430  6605              mov.l   #0, r5
  FFF2C432  7551AC            cmp     #-54h, r1
  FFF2C435  2907              blt.b   loc_FFF2C43C  ; XREF OUT: 0xFFF2C43C:loc_FFF2C43C
  FFF2C437  7551AF            cmp     #-51h, r1
  FFF2C43A  2B0C              ble.b   loc_FFF2C446  ; XREF OUT: 0xFFF2C446:loc_FFF2C446
loc_FFF2C43C:
  ; XREF IN: 0xFFF2C435(Code_Near_Jump)
  FFF2C43C  75517B            cmp     #7Bh, r1 ; '{'
  FFF2C43F  2909              blt.b   loc_FFF2C448  ; XREF OUT: 0xFFF2C448:loc_FFF2C448
  FFF2C441  75517F            cmp     #7Fh, r1
  FFF2C444  2A04              bgt.b   loc_FFF2C448  ; XREF OUT: 0xFFF2C448:loc_FFF2C448
loc_FFF2C446:
  ; XREF IN: 0xFFF2C43A(Code_Near_Jump)
  FFF2C446  6615              mov.l   #1, r5
loc_FFF2C448:
  ; XREF IN: 0xFFF2C43F(Code_Near_Jump), 0xFFF2C444(Code_Near_Jump)
  FFF2C448  EF51              mov.l   r5, r1
  FFF2C44A  02                rts
