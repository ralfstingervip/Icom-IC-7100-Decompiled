; ============================================================================
; Function: isr_vec_222
; Address:  0xFFF42D66 - 0xFFF42DBA (size=142 bytes, chunks=3)
; Callers (5):
;   <- 0xFFF00378 (non-func) [Code_Near_Jump]
;   <- 0xFFF0037C (non-func) [Code_Near_Jump]
;   <- 0xFFF0CA0B (sub_FFF0C9C9) [Code_Near_Jump]
;   <- 0xFFF0CA17 (sub_FFF0CA0D) [Code_Near_Jump]
;   <- 0xFFF0CA1C (sub_FFF0CA0D) [Code_Near_Jump]
; Callees (1):
;   -> 0xFFF0BE18 (sub_FFF0BE18) [Code_Near_Call]
; ============================================================================

; --- Chunk 0xFFF42D66..0xFFF42DBA ---
isr_vec_222:
  ; XREF IN: 0xFFF00378(Code_Near_Jump), 0xFFF0037C(Code_Near_Jump)
  FFF42D66  60C0              sub     #0Ch, sp
  FFF42D68  FB2E508208        mov.l   #SCI2_BASE, r2  ; XREF OUT: 0x00088250:SCI2_BASE
  FFF42D6D  C12004            mov.b   4[r2], 0Ch+var_C[sp]
  FFF42D70  C5200504          mov.b   5[r2], 0Ch+var_8[sp]
  FFF42D74  FD6A03            mvfc    psw, r3
  FFF42D77  6604              mov.l   #0, r4
  FFF42D79  7D03              btst    #10h, r3
  FFF42D7B  13                beq.s   loc_FFF42D7E  ; XREF OUT: 0xFFF42D7E:loc_FFF42D7E
  FFF42D7C  6614              mov.l   #1, r4
loc_FFF42D7E:
  ; XREF IN: 0xFFF42D7B(Code_Near_Jump)
  FFF42D7E  8204              mov.b   r4, 0Ch+var_4[sp]
  FFF42D80  7FB8              clrpsw  i
loc_FFF42D82:
  ; XREF IN: 0xFFF42D87(Code_Near_Jump)
  FFF42D82  FD6A05            mvfc    psw, r5
  FFF42D85  7D05              btst    #10h, r5
  FFF42D87  21FB              bne.b   loc_FFF42D82  ; XREF OUT: 0xFFF42D82:loc_FFF42D82
  FFF42D89  B125              movu.b  4[r2], r5
  FFF42D8B  FD74C538          tst     #38h, r5 ; '8'
  FFF42D8F  2012              beq.b   loc_FFF42DA1  ; XREF OUT: 0xFFF42DA1:loc_FFF42DA1
  FFF42D91  B125              movu.b  4[r2], r5
  FFF42D93  7625C700          and     #0C7h, r5
  FFF42D97  8125              mov.b   r5, 4[r2]
loc_FFF42D99:
  ; XREF IN: 0xFFF42D9F(Code_Near_Jump)
  FFF42D99  B125              movu.b  4[r2], r5
  FFF42D9B  FD74C538          tst     #38h, r5 ; '8'
  FFF42D9F  21FA              bne.b   loc_FFF42D99  ; XREF OUT: 0xFFF42D99:loc_FFF42D99
loc_FFF42DA1:
  ; XREF IN: 0xFFF42D8F(Code_Near_Jump)
  FFF42DA1  B205              movu.b  0Ch+var_4[sp], r5
  FFF42DA3  6105              cmp     #0, r5
  FFF42DA5  13                beq.s   loc_FFF42DA8  ; XREF OUT: 0xFFF42DA8:loc_FFF42DA8
  FFF42DA6  7FA8              setpsw  i
loc_FFF42DA8:
  ; XREF IN: 0xFFF42DA5(Code_Near_Jump)
  FFF42DA8  5802              movu.b  0Ch+var_C[sp], r2
  FFF42DAA  B101              movu.b  0Ch+var_8[sp], r1
  FFF42DAC  056C90FC          bsr.a   sub_FFF0BE18  ; XREF OUT: 0xFFF0BE18:sub_FFF0BE18
  FFF42DB0  5802              movu.b  0Ch+var_C[sp], r2
  FFF42DB2  B101              movu.b  0Ch+var_8[sp], r1
  FFF42DB4  62C0              add     #0Ch, sp
  FFF42DB6  0469A9FC          bra.a   loc_FFF0D71F  ; XREF OUT: 0xFFF0D71F:loc_FFF0D71F
; --- Chunk 0xFFF0CA2C..0xFFF0CA3F ---
loc_FFF0CA2C:
  ; XREF IN: 0xFFF0CA0B(Code_Near_Jump), 0xFFF0CA17(Code_Near_Jump), 0xFFF0CA1C(Code_Near_Jump), 0xFFF0D725(Code_Near_Jump)
  FFF0CA2C  FB5274030000      mov.l   #byte_374, r5  ; XREF OUT: 0x00000374:byte_374
  FFF0CA32  FB42F8030000      mov.l   #byte_3F8, r4  ; XREF OUT: 0x000003F8:byte_3F8
  FFF0CA38  F15611            bset    #6, 11h[r5].b
  FFF0CA3B  F84600            mov.l   #0, [r4]
  FFF0CA3E  02                rts
; --- Chunk 0xFFF0D71F..0xFFF0D746 ---
loc_FFF0D71F:
  ; XREF IN: 0xFFF42DB6(Code_Near_Jump)
  FFF0D71F  752238            and     #38h, r2 ; '8'
  FFF0D722  6102              cmp     #0, r2
  FFF0D724  14                beq.s   loc_FFF0D728  ; XREF OUT: 0xFFF0D728:loc_FFF0D728
  FFF0D725  3807F3            bra.w   loc_FFF0CA2C  ; XREF OUT: 0xFFF0CA2C:loc_FFF0CA2C
loc_FFF0D728:
  ; XREF IN: 0xFFF0D724(Code_Near_Jump)
  FFF0D728  FB32A4020000      mov.l   #byte_2A4, r3  ; XREF OUT: 0x000002A4:byte_2A4
  FFF0D72E  A8B5              mov.l   8[r3], r5
  FFF0D730  FB42B0020000      mov.l   #byte_2B0, r4  ; XREF OUT: 0x000002B0:byte_2B0
  FFF0D736  FE0541            mov.b   r1, [r5, r4]
  FFF0D739  6215              add     #1, r5
  FFF0D73B  A0B5              mov.l   r5, 8[r3]
  FFF0D73D  7555C1            cmp     #-3Fh, r5
  FFF0D740  2905              blt.b   loc_FFF0D745  ; XREF OUT: 0xFFF0D745:loc_FFF0D745
  FFF0D742  3E3200            mov.l   #0, 8[r3]
loc_FFF0D745:
  ; XREF IN: 0xFFF0D740(Code_Near_Jump)
  FFF0D745  02                rts
