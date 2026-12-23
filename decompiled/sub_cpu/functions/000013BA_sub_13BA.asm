; ============================================================================
; Function: sub_13BA
; Address:  0x000013BA - 0x0000140A (size=80 bytes, chunks=1)
; Callers (2):
;   <- 0x00001412 (sub_140A) [Code_Near_Call]
;   <- 0x0000141E (sub_140A) [Code_Near_Call]
; ============================================================================

sub_13BA:
  ; XREF IN: 0x00001412(Code_Near_Call), 0x0000141E(Code_Near_Call)
  000013BA  01206DF4          stm.l   er4-er6, @-sp
  000013BE  0C9C              mov.b   r1l, r4l
  000013C0  0F86              mov.l   er0, er6
  000013C2  1AD5              sub.l   er5, er5
  000013C4  1899              sub.b   r1l, r1l
  000013C6  4036              bra     loc_13FE:8  ; XREF OUT: 0x000013FE:loc_13FE
loc_13C8:
  ; XREF IN: 0x00001400(Code_Near_Jump)
  000013C8  1075              shll.l  #2, er5
  000013CA  1075              shll.l  #2, er5
  000013CC  0FD0              mov.l   er5, er0
  000013CE  6C68              mov.b   @er6+, r0l
  000013D0  A830              cmp.b   #0x30, r0l ; '0'
  000013D2  4510              bcs     loc_13E4:8  ; XREF OUT: 0x000013E4:loc_13E4
  000013D4  A839              cmp.b   #0x39, r0l ; '9'
  000013D6  420C              bhi     loc_13E4:8  ; XREF OUT: 0x000013E4:loc_13E4
  000013D8  1750              extu.w  r0
  000013DA  79300030          sub.w   #0x30, r0 ; '0'
  000013DE  17F0              exts.l  er0
  000013E0  0A85              add.l   er0, er5
  000013E2  4018              bra     loc_13FC:8  ; XREF OUT: 0x000013FC:loc_13FC
loc_13E4:
  ; XREF IN: 0x000013D2(Code_Near_Jump), 0x000013D6(Code_Near_Jump)
  000013E4  A82D              cmp.b   #0x2D, r0l ; '-'
  000013E6  4714              beq     loc_13FC:8  ; XREF OUT: 0x000013FC:loc_13FC
  000013E8  A82E              cmp.b   #0x2E, r0l ; '.'
  000013EA  4710              beq     loc_13FC:8  ; XREF OUT: 0x000013FC:loc_13FC
  000013EC  A841              cmp.b   #0x41, r0l ; 'A'
  000013EE  470C              beq     loc_13FC:8  ; XREF OUT: 0x000013FC:loc_13FC
  000013F0  A84A              cmp.b   #0x4A, r0l ; 'J'
  000013F2  4708              beq     loc_13FC:8  ; XREF OUT: 0x000013FC:loc_13FC
  000013F4  A845              cmp.b   #0x45, r0l ; 'E'
  000013F6  4704              beq     loc_13FC:8  ; XREF OUT: 0x000013FC:loc_13FC
  000013F8  1AD5              sub.l   er5, er5
  000013FA  4006              bra     loc_1402:8  ; XREF OUT: 0x00001402:loc_1402
loc_13FC:
  ; XREF IN: 0x000013E2(Code_Near_Jump), 0x000013E6(Code_Near_Jump), 0x000013EA(Code_Near_Jump), 0x000013EE(Code_Near_Jump), 0x000013F2(Code_Near_Jump), 0x000013F6(Code_Near_Jump)
  000013FC  0A09              inc.b   r1l
loc_13FE:
  ; XREF IN: 0x000013C6(Code_Near_Jump)
  000013FE  1CC9              cmp.b   r4l, r1l
  00001400  45C6              bcs     loc_13C8:8  ; XREF OUT: 0x000013C8:loc_13C8
loc_1402:
  ; XREF IN: 0x000013FA(Code_Near_Jump)
  00001402  0FD0              mov.l   er5, er0
  00001404  01206D76          ldm.l   @sp+, er4-er6
  00001408  5470              rts
