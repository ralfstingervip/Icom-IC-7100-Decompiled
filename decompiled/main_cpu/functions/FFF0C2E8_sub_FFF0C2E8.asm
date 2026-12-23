; ============================================================================
; Function: sub_FFF0C2E8
; Address:  0xFFF0C2E8 - 0xFFF0C33E (size=86 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF0C3A3 (sub_FFF0C816) [Code_Near_Call]
;   <- 0xFFF0D6E3 (sub_FFF0D6AF) [Code_Near_Jump]
;   <- 0xFFF0D8B5 (sub_FFF0D89D) [Code_Near_Call]
; Callees (6):
;   -> 0xFFF66283 (sub_FFF66283) [Code_Near_Call]
;   -> 0xFFF6F249 (sub_FFF6F249) [Code_Near_Call]
;   -> 0xFFF6F253 (sub_FFF6F253) [Code_Near_Call]
;   -> 0xFFF6D9C0 (sub_FFF6D9C0) [Code_Near_Call]
;   -> 0xFFF0C186 (sub_FFF0C186) [Code_Near_Call]
;   -> 0xFFF05BD0 (sub_FFF05BD0) [Code_Near_Call]
; ============================================================================

sub_FFF0C2E8:
  ; XREF IN: 0xFFF0C3A3(Code_Near_Call), 0xFFF0D6E3(Code_Near_Jump), 0xFFF0D8B5(Code_Near_Call)
  FFF0C2E8  7EA6              push.l  r6
  FFF0C2EA  6612              mov.l   #1, r2
  FFF0C2EC  EF16              mov.l   r1, r6
  FFF0C2EE  EF21              mov.l   r2, r1
  FFF0C2F0  05939F05          bsr.a   sub_FFF66283  ; XREF OUT: 0xFFF66283:sub_FFF66283
  FFF0C2F4  05552F06          bsr.a   sub_FFF6F249  ; XREF OUT: 0xFFF6F249:sub_FFF6F249
  FFF0C2F8  6601              mov.l   #0, r1
  FFF0C2FA  05592F06          bsr.a   sub_FFF6F253  ; XREF OUT: 0xFFF6F253:sub_FFF6F253
  FFF0C2FE  6601              mov.l   #0, r1
  FFF0C300  05C01606          bsr.a   sub_FFF6D9C0  ; XREF OUT: 0xFFF6D9C0:sub_FFF6D9C0
  FFF0C304  6605              mov.l   #0, r5
  FFF0C306  FB4274030000      mov.l   #byte_374, r4  ; XREF OUT: 0x00000374:byte_374
  FFF0C30C  A04D              mov.l   r5, 4[r4]
  FFF0C30E  A0C5              mov.l   r5, 8[r4]
  FFF0C310  8345              mov.b   r5, 0Ch[r4]
  FFF0C312  6631              mov.l   #3, r1
  FFF0C314  3972FE            bsr.w   sub_FFF0C186  ; XREF OUT: 0xFFF0C186:sub_FFF0C186
  FFF0C317  FB5274030000      mov.l   #byte_374, r5  ; XREF OUT: 0x00000374:byte_374
  FFF0C31D  5B66              movu.b  r6, r6
  FFF0C31F  F15C11            bclr    #4, 11h[r5].b
  FFF0C322  6106              cmp     #0, r6
  FFF0C324  200F              beq.b   loc_FFF0C333  ; XREF OUT: 0xFFF0C333:loc_FFF0C333
  FFF0C326  F55111            btst    #1, 11h[r5].b
  FFF0C329  FCDB52            scgeu.l r5
  FFF0C32C  1F                bne.s   loc_FFF0C333  ; XREF OUT: 0xFFF0C333:loc_FFF0C333
  FFF0C32D  66F1              mov.l   #0Fh, r1
  FFF0C32F  05A198FF          bsr.a   sub_FFF05BD0  ; XREF OUT: 0xFFF05BD0:sub_FFF05BD0
loc_FFF0C333:
  ; XREF IN: 0xFFF0C324(Code_Near_Jump), 0xFFF0C32C(Code_Near_Jump)
  FFF0C333  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF0C339  F054              bset    #4, [r5].b
  FFF0C33B  3F6601            rtsd    #4, r6-r6
