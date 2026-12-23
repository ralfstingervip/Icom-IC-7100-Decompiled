; ============================================================================
; Function: sub_FFF56DBE
; Address:  0xFFF56DBE - 0xFFF56DD3 (size=21 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF56BA8 (sub_FFF56BA0) [Code_Near_Call]
;   <- 0xFFF56C25 (sub_FFF56BF2) [Code_Near_Call]
;   <- 0xFFF56E93 (sub_FFF56E91) [Code_Near_Call]
; ============================================================================

sub_FFF56DBE:
  ; XREF IN: 0xFFF56BA8(Code_Near_Call), 0xFFF56C25(Code_Near_Call), 0xFFF56E93(Code_Near_Call)
  FFF56DBE  6040              sub     #4, sp
  FFF56DC0  5B11              movu.b  r1, r1
  FFF56DC2  6141              cmp     #4, r1
  FFF56DC4  280D              bge.b   loc_FFF56DD1  ; XREF OUT: 0xFFF56DD1:loc_FFF56DD1
  FFF56DC6  FB524EEFF9FF      mov.l   #unk_FFF9EF4E, r5  ; XREF OUT: 0xFFF9EF4E:unk_FFF9EF4E
  FFF56DCC  E050              mov.l   [r5], 4+var_4[sp]
  FFF56DCE  FEC101            movu.b  [r1, sp], r1
loc_FFF56DD1:
  ; XREF IN: 0xFFF56DC4(Code_Near_Jump)
  FFF56DD1  6701              rtsd    #1
