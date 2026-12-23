; ============================================================================
; Function: sub_FFFFC226
; Address:  0xFFFFC226 - 0xFFFFC280 (size=90 bytes, chunks=1)
; Callers (8):
;   <- 0xFFF05FCE (sub_FFF05F65) [Code_Near_Call]
;   <- 0xFFF06127 (sub_FFF06096) [Code_Near_Call]
;   <- 0xFFF061F3 (sub_FFF061EB) [Code_Near_Call]
;   <- 0xFFF063DA (sub_FFF063A0) [Code_Near_Call]
;   <- 0xFFF065A5 (sub_FFF06567) [Code_Near_Call]
;   <- 0xFFF06885 (sub_FFF067C5) [Code_Near_Call]
;   <- 0xFFFFC2B3 (sub_FFFFC2A1) [Code_Near_Call]
;   <- 0xFFFFC771 (sub_FFFFC651) [Code_Near_Call]
; ============================================================================

sub_FFFFC226:
  ; XREF IN: 0xFFF05FCE(Code_Near_Call), 0xFFF06127(Code_Near_Call), 0xFFF061F3(Code_Near_Call), 0xFFF063DA(Code_Near_Call), 0xFFF065A5(Code_Near_Call), 0xFFF06885(Code_Near_Call), 0xFFFFC2B3(Code_Near_Call), 0xFFFFC771(Code_Near_Call)
  FFFFC226  7100F0            add     #-10h, sp, sp
  FFFFC229  FB2E508208        mov.l   #SCI2_BASE, r2  ; XREF OUT: 0x00088250:SCI2_BASE
  FFFFC22E  B124              movu.b  4[r2], r4
  FFFFC230  E301              mov.l   r1, 10h+var_10[sp]
  FFFFC232  3C0401            mov.b   #1, 10h+var_C[sp]
  FFFFC235  8204              mov.b   r4, 10h+var_8[sp]
  FFFFC237  FD74C478          tst     #78h, r4 ; 'x'
  FFFFC23B  2041              beq.b   loc_FFFFC27C  ; XREF OUT: 0xFFFFC27C:loc_FFFFC27C
  FFFFC23D  FD74C460          tst     #60h, r4 ; '`'
  FFFFC241  17                beq.s   loc_FFFFC248  ; XREF OUT: 0xFFFFC248:loc_FFFFC248
  FFFFC242  C12105            mov.b   5[r2], [r1]
  FFFFC245  3C0400            mov.b   #0, 10h+var_C[sp]
loc_FFFFC248:
  ; XREF IN: 0xFFFFC241(Code_Near_Jump)
  FFFFC248  FD6A03            mvfc    psw, r3
  FFFFC24B  6605              mov.l   #0, r5
  FFFFC24D  7D03              btst    #10h, r3
  FFFFC24F  13                beq.s   loc_FFFFC252  ; XREF OUT: 0xFFFFC252:loc_FFFFC252
  FFFFC250  6615              mov.l   #1, r5
loc_FFFFC252:
  ; XREF IN: 0xFFFFC24F(Code_Near_Jump)
  FFFFC252  8305              mov.b   r5, 10h+var_4[sp]
  FFFFC254  7FB8              clrpsw  i
loc_FFFFC256:
  ; XREF IN: 0xFFFFC25B(Code_Near_Jump)
  FFFFC256  FD6A05            mvfc    psw, r5
  FFFFC259  7D05              btst    #10h, r5
  FFFFC25B  21FB              bne.b   loc_FFFFC256  ; XREF OUT: 0xFFFFC256:loc_FFFFC256
  FFFFC25D  B125              movu.b  4[r2], r5
  FFFFC25F  FD74C538          tst     #38h, r5 ; '8'
  FFFFC263  2012              beq.b   loc_FFFFC275  ; XREF OUT: 0xFFFFC275:loc_FFFFC275
  FFFFC265  B125              movu.b  4[r2], r5
  FFFFC267  7625C700          and     #0C7h, r5
  FFFFC26B  8125              mov.b   r5, 4[r2]
loc_FFFFC26D:
  ; XREF IN: 0xFFFFC273(Code_Near_Jump)
  FFFFC26D  B125              movu.b  4[r2], r5
  FFFFC26F  FD74C538          tst     #38h, r5 ; '8'
  FFFFC273  21FA              bne.b   loc_FFFFC26D  ; XREF OUT: 0xFFFFC26D:loc_FFFFC26D
loc_FFFFC275:
  ; XREF IN: 0xFFFFC263(Code_Near_Jump)
  FFFFC275  B305              movu.b  10h+var_4[sp], r5
  FFFFC277  6105              cmp     #0, r5
  FFFFC279  13                beq.s   loc_FFFFC27C  ; XREF OUT: 0xFFFFC27C:loc_FFFFC27C
  FFFFC27A  7FA8              setpsw  i
loc_FFFFC27C:
  ; XREF IN: 0xFFFFC23B(Code_Near_Jump), 0xFFFFC279(Code_Near_Jump)
  FFFFC27C  B101              movu.b  10h+var_C[sp], r1
  FFFFC27E  6704              rtsd    #4
