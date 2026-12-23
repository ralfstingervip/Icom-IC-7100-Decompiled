; ============================================================================
; Function: sub_60EC
; Address:  0x000060EC - 0x00006154 (size=104 bytes, chunks=1)
; Callers (4):
;   <- 0x00005752 (sub_5738) [Code_Near_Call]
;   <- 0x00005766 (sub_5738) [Code_Near_Call]
;   <- 0x00005E46 (sub_5CC0) [Code_Near_Call]
;   <- 0x00006172 (sub_6154) [Code_Near_Call]
; ============================================================================

sub_60EC:
  ; XREF IN: 0x00005752(Code_Near_Call), 0x00005766(Code_Near_Call), 0x00005E46(Code_Near_Call), 0x00006172(Code_Near_Call)
  000060EC  01306DF0          stm.l   er0-er3, @-sp
  000060F0  6DF4              push.w  r4
  000060F2  7309              btst    #0, r1l
  000060F4  4708              beq     loc_60FE:8  ; XREF OUT: 0x000060FE:loc_60FE
  000060F6  6C0B              mov.b   @er0+, r3l
  000060F8  689B              mov.b   r3l, @er1
  000060FA  0B01              adds    #1, er1
  000060FC  1B72              dec.l   #1, er2
loc_60FE:
  ; XREF IN: 0x000060F4(Code_Near_Jump)
  000060FE  0D24              mov.w   r2, r4
  00006100  1132              shlr.l  er2
  00006102  7308              btst    #0, r0l
  00006104  4722              beq     loc_6128:8  ; XREF OUT: 0x00006128:loc_6128
  00006106  1132              shlr.l  er2
  00006108  4714              beq     loc_611E:8  ; XREF OUT: 0x0000611E:loc_611E
loc_610A:
  ; XREF IN: 0x0000611C(Code_Near_Jump)
  0000610A  6C03              mov.b   @er0+, r3h
  0000610C  6C0B              mov.b   @er0+, r3l
  0000610E  0D3B              mov.w   r3, e3
  00006110  6C03              mov.b   @er0+, r3h
  00006112  6C0B              mov.b   @er0+, r3l
  00006114  01006993          mov.l   er3, @er1
  00006118  0B91              adds    #4, er1
  0000611A  1B72              dec.l   #1, er2
  0000611C  46EC              bne     loc_610A:8  ; XREF OUT: 0x0000610A:loc_610A
loc_611E:
  ; XREF IN: 0x00006108(Code_Near_Jump)
  0000611E  731C              btst    #1, r4l
  00006120  4722              beq     loc_6144:8  ; XREF OUT: 0x00006144:loc_6144
  00006122  6C03              mov.b   @er0+, r3h
  00006124  6C0B              mov.b   @er0+, r3l
  00006126  4018              bra     loc_6140:8  ; XREF OUT: 0x00006140:loc_6140
loc_6128:
  ; XREF IN: 0x00006104(Code_Near_Jump)
  00006128  1132              shlr.l  er2
  0000612A  470E              beq     loc_613A:8  ; XREF OUT: 0x0000613A:loc_613A
loc_612C:
  ; XREF IN: 0x00006138(Code_Near_Jump)
  0000612C  01006D03          mov.l   @er0+, er3
  00006130  01006993          mov.l   er3, @er1
  00006134  0B91              adds    #4, er1
  00006136  1B72              dec.l   #1, er2
  00006138  46F2              bne     loc_612C:8  ; XREF OUT: 0x0000612C:loc_612C
loc_613A:
  ; XREF IN: 0x0000612A(Code_Near_Jump)
  0000613A  731C              btst    #1, r4l
  0000613C  4706              beq     loc_6144:8  ; XREF OUT: 0x00006144:loc_6144
  0000613E  6D03              mov.w   @er0+, r3
loc_6140:
  ; XREF IN: 0x00006126(Code_Near_Jump)
  00006140  6993              mov.w   r3, @er1
  00006142  0B81              adds    #2, er1
loc_6144:
  ; XREF IN: 0x00006120(Code_Near_Jump), 0x0000613C(Code_Near_Jump)
  00006144  730C              btst    #0, r4l
  00006146  4704              beq     loc_614C:8  ; XREF OUT: 0x0000614C:loc_614C
  00006148  680B              mov.b   @er0, r3l
  0000614A  689B              mov.b   r3l, @er1
loc_614C:
  ; XREF IN: 0x00006146(Code_Near_Jump)
  0000614C  6D74              pop.w   r4
  0000614E  01306D73          ldm.l   @sp+, er0-er3
  00006152  5470              rts
