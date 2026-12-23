; ============================================================================
; Function: sub_1346
; Address:  0x00001346 - 0x000013BA (size=116 bytes, chunks=1)
; Callers (1):
;   <- 0x00001500 (sub_1452) [Code_Near_Call]
; Callees (1):
;   -> 0x000016CC (sub_16CC) [Code_Near_Call]
; ============================================================================

sub_1346:
  ; XREF IN: 0x00001500(Code_Near_Call)
  00001346  01206DF4          stm.l   er4-er6, @-sp
  0000134A  1B87              subs    #2, sp
  0000134C  0F85              mov.l   er0, er5
  0000134E  6809              mov.b   @er0, r1l
  00001350  A963              cmp.b   #0x63, r1l ; 'c'
  00001352  4758              beq     loc_13AC:8  ; XREF OUT: 0x000013AC:loc_13AC
  00001354  7A0600000500      mov.l   #0x500, er6
  0000135A  0FE0              mov.l   er6, er0
  0000135C  7A0100000518      mov.l   #0x518, er1
  00001362  7904000A          mov.w   #0xA, r4
  00001366  69F4              mov.w   r4, @sp
  00001368  5E0016CC          jsr     sub_16CC:24  ; XREF OUT: 0x000016CC:sub_16CC
  0000136C  0C88              mov.b   r0l, r0l
  0000136E  473C              beq     loc_13AC:8  ; XREF OUT: 0x000013AC:loc_13AC
  00001370  6859              mov.b   @er5, r1l
  00001372  A91E              cmp.b   #0x1E, r1l
  00001374  4616              bne     loc_138C:8  ; XREF OUT: 0x0000138C:loc_138C
  00001376  0FE0              mov.l   er6, er0
  00001378  7A0100000522      mov.l   #0x522, er1
  0000137E  69F4              mov.w   r4, @sp
  00001380  5E0016CC          jsr     sub_16CC:24  ; XREF OUT: 0x000016CC:sub_16CC
  00001384  0C88              mov.b   r0l, r0l
  00001386  4604              bne     loc_138C:8  ; XREF OUT: 0x0000138C:loc_138C
  00001388  F91E              mov.b   #0x1E, r1l
  0000138A  4022              bra     loc_13AE:8  ; XREF OUT: 0x000013AE:loc_13AE
loc_138C:
  ; XREF IN: 0x00001374(Code_Near_Jump), 0x00001386(Code_Near_Jump)
  0000138C  6859              mov.b   @er5, r1l
  0000138E  A928              cmp.b   #0x28, r1l ; '('
  00001390  4616              bne     loc_13A8:8  ; XREF OUT: 0x000013A8:loc_13A8
  00001392  0FE0              mov.l   er6, er0
  00001394  7A010000052C      mov.l   #0x52C, er1
  0000139A  69F4              mov.w   r4, @sp
  0000139C  5E0016CC          jsr     sub_16CC:24  ; XREF OUT: 0x000016CC:sub_16CC
  000013A0  0C88              mov.b   r0l, r0l
  000013A2  4604              bne     loc_13A8:8  ; XREF OUT: 0x000013A8:loc_13A8
  000013A4  F928              mov.b   #0x28, r1l ; '('
  000013A6  4006              bra     loc_13AE:8  ; XREF OUT: 0x000013AE:loc_13AE
loc_13A8:
  ; XREF IN: 0x00001390(Code_Near_Jump), 0x000013A2(Code_Near_Jump)
  000013A8  F90A              mov.b   #0xA, r1l
  000013AA  4002              bra     loc_13AE:8  ; XREF OUT: 0x000013AE:loc_13AE
loc_13AC:
  ; XREF IN: 0x00001352(Code_Near_Jump), 0x0000136E(Code_Near_Jump)
  000013AC  F963              mov.b   #0x63, r1l ; 'c'
loc_13AE:
  ; XREF IN: 0x0000138A(Code_Near_Jump), 0x000013A6(Code_Near_Jump), 0x000013AA(Code_Near_Jump)
  000013AE  68D9              mov.b   r1l, @er5
  000013B0  0C98              mov.b   r1l, r0l
  000013B2  0BF7              inc.l   #2, sp
  000013B4  01206D76          ldm.l   @sp+, er4-er6
  000013B8  5470              rts
