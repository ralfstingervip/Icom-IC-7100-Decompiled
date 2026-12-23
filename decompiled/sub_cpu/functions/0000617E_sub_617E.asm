; ============================================================================
; Function: sub_617E
; Address:  0x0000617E - 0x000061BC (size=62 bytes, chunks=1)
; Callers (7):
;   <- 0x000044C0 (sub_44AE) [Code_Near_Call]
;   <- 0x00004C9A (sub_4C4C) [Code_Near_Call]
;   <- 0x00004D74 (sub_4C4C) [Code_Near_Call]
;   <- 0x000058E6 (sub_5738) [Code_Near_Call]
;   <- 0x000059E2 (sub_59CC) [Code_Near_Call]
;   <- 0x000059F4 (sub_59CC) [Code_Near_Call]
;   <- 0x00005C6A (sub_5C52) [Code_Near_Call]
; ============================================================================

sub_617E:
  ; XREF IN: 0x000044C0(Code_Near_Call), 0x00004C9A(Code_Near_Call), 0x00004D74(Code_Near_Call), 0x000058E6(Code_Near_Call), 0x000059E2(Code_Near_Call), 0x000059F4(Code_Near_Call), 0x00005C6A(Code_Near_Call), 0x00006398(Data_Read)
  0000617E  6DF3              push.w  r3
  00006180  01006DF2          push.l  er2
  00006184  01006F72000A      mov.l   @(arg_0:16,sp), er2
  0000618A  4728              beq     loc_61B4:8  ; XREF OUT: 0x000061B4:loc_61B4
  0000618C  0AA0              add.l   er2, er0
  0000618E  7308              btst    #0, r0l
  00006190  4706              beq     loc_6198:8  ; XREF OUT: 0x00006198:loc_6198
  00006192  6C89              mov.b   r1l, @-er0
  00006194  1B72              dec.l   #1, er2
  00006196  471C              beq     loc_61B4:8  ; XREF OUT: 0x000061B4:loc_61B4
loc_6198:
  ; XREF IN: 0x00006190(Code_Near_Jump)
  00006198  0C91              mov.b   r1l, r1h
  0000619A  0D19              mov.w   r1, e1
  0000619C  0D23              mov.w   r2, r3
  0000619E  1172              shlr.l  #2, er2
  000061A0  4708              beq     loc_61AA:8  ; XREF OUT: 0x000061AA:loc_61AA
loc_61A2:
  ; XREF IN: 0x000061A8(Code_Near_Jump)
  000061A2  01006D81          mov.l   er1, @-er0
  000061A6  1B72              dec.l   #1, er2
  000061A8  46F8              bne     loc_61A2:8  ; XREF OUT: 0x000061A2:loc_61A2
loc_61AA:
  ; XREF IN: 0x000061A0(Code_Near_Jump)
  000061AA  EB03              and.b   #3, r3l
  000061AC  4706              beq     loc_61B4:8  ; XREF OUT: 0x000061B4:loc_61B4
loc_61AE:
  ; XREF IN: 0x000061B2(Code_Near_Jump)
  000061AE  6C89              mov.b   r1l, @-er0
  000061B0  1A0B              dec.b   r3l
  000061B2  46FA              bne     loc_61AE:8  ; XREF OUT: 0x000061AE:loc_61AE
loc_61B4:
  ; XREF IN: 0x0000618A(Code_Near_Jump), 0x00006196(Code_Near_Jump), 0x000061AC(Code_Near_Jump)
  000061B4  01006D72          pop.l   er2
  000061B8  6D73              pop.w   r3
  000061BA  5470              rts
