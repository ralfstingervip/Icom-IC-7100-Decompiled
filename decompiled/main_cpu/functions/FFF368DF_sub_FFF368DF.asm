; ============================================================================
; Function: sub_FFF368DF
; Address:  0xFFF368DF - 0xFFF3698E (size=175 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF369CD (sub_FFF3698E) [Code_Near_Call]
; Callees (5):
;   -> 0xFFF3BEB5 (sub_FFF3BEB5) [Code_Near_Call]
;   -> 0xFFF3C35B (sub_FFF3C35B) [Code_Near_Call]
;   -> 0xFFF377D9 (sub_FFF377D9) [Code_Near_Call]
;   -> 0xFFF3E4C5 (sub_FFF3E4C5) [Code_Near_Call]
;   -> 0xFFF68830 (sub_FFF68830) [Code_Near_Call]
; ============================================================================

sub_FFF368DF:
  ; XREF IN: 0xFFF369CD(Code_Near_Call)
  FFF368DF  6E67              pushm   r6-r7
  FFF368E1  FB52A8D50000      mov.l   #byte_D5A8, r5  ; XREF OUT: 0x0000D5A8:byte_D5A8
  FFF368E7  6616              mov.l   #1, r6
  FFF368E9  F456              btst    #6, [r5].b
  FFF368EB  3B9E00            bne.w   loc_FFF36989  ; XREF OUT: 0xFFF36989:loc_FFF36989
  FFF368EE  05C75500          bsr.a   sub_FFF3BEB5  ; XREF OUT: 0xFFF3BEB5:sub_FFF3BEB5
  FFF368F2  6101              cmp     #0, r1
  FFF368F4  3B9500            bne.w   loc_FFF36989  ; XREF OUT: 0xFFF36989:loc_FFF36989
  FFF368F7  FB72CFC00000      mov.l   #byte_C0CF, r7  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF368FD  B97D              movu.w  0Ah[r7], r5
  FFF368FF  755524            cmp     #24h, r5 ; '$'
  FFF36902  3A8700            beq.w   loc_FFF36989  ; XREF OUT: 0xFFF36989:loc_FFF36989
  FFF36905  75419C            mov.l   #-64h, r1
  FFF36908  05535A00          bsr.a   sub_FFF3C35B  ; XREF OUT: 0xFFF3C35B:sub_FFF3C35B
  FFF3690C  6101              cmp     #0, r1
  FFF3690E  217B              bne.b   loc_FFF36989  ; XREF OUT: 0xFFF36989:loc_FFF36989
  FFF36910  754197            mov.l   #-69h, r1
  FFF36913  05485A00          bsr.a   sub_FFF3C35B  ; XREF OUT: 0xFFF3C35B:sub_FFF3C35B
  FFF36917  6101              cmp     #0, r1
  FFF36919  2170              bne.b   loc_FFF36989  ; XREF OUT: 0xFFF36989:loc_FFF36989
  FFF3691B  B97D              movu.w  0Ah[r7], r5
  FFF3691D  75558D            cmp     #-73h, r5
  FFF36920  2069              beq.b   loc_FFF36989  ; XREF OUT: 0xFFF36989:loc_FFF36989
  FFF36922  755536            cmp     #36h, r5 ; '6'
  FFF36925  2064              beq.b   loc_FFF36989  ; XREF OUT: 0xFFF36989:loc_FFF36989
  FFF36927  755538            cmp     #38h, r5 ; '8'
  FFF3692A  205F              beq.b   loc_FFF36989  ; XREF OUT: 0xFFF36989:loc_FFF36989
  FFF3692C  75553C            cmp     #3Ch, r5 ; '<'
  FFF3692F  205A              beq.b   loc_FFF36989  ; XREF OUT: 0xFFF36989:loc_FFF36989
  FFF36931  05A80E00          bsr.a   sub_FFF377D9  ; XREF OUT: 0xFFF377D9:sub_FFF377D9
  FFF36935  6111              cmp     #1, r1
  FFF36937  2052              beq.b   loc_FFF36989  ; XREF OUT: 0xFFF36989:loc_FFF36989
  FFF36939  B97D              movu.w  0Ah[r7], r5
  FFF3693B  6165              cmp     #6, r5
  FFF3693D  204C              beq.b   loc_FFF36989  ; XREF OUT: 0xFFF36989:loc_FFF36989
  FFF3693F  6175              cmp     #7, r5
  FFF36941  2048              beq.b   loc_FFF36989  ; XREF OUT: 0xFFF36989:loc_FFF36989
  FFF36943  61B5              cmp     #0Bh, r5
  FFF36945  2044              beq.b   loc_FFF36989  ; XREF OUT: 0xFFF36989:loc_FFF36989
  FFF36947  61C5              cmp     #0Ch, r5
  FFF36949  2040              beq.b   loc_FFF36989  ; XREF OUT: 0xFFF36989:loc_FFF36989
  FFF3694B  7555CF            cmp     #-31h, r5
  FFF3694E  203B              beq.b   loc_FFF36989  ; XREF OUT: 0xFFF36989:loc_FFF36989
  FFF36950  754129            mov.l   #29h, r1 ; ')'
  FFF36953  05085A00          bsr.a   sub_FFF3C35B  ; XREF OUT: 0xFFF3C35B:sub_FFF3C35B
  FFF36957  6101              cmp     #0, r1
  FFF36959  2130              bne.b   loc_FFF36989  ; XREF OUT: 0xFFF36989:loc_FFF36989
  FFF3695B  FB52A9D50000      mov.l   #byte_D5A9, r5  ; XREF OUT: 0x0000D5A9:byte_D5A9
  FFF36961  F456              btst    #6, [r5].b
  FFF36963  2126              bne.b   loc_FFF36989  ; XREF OUT: 0xFFF36989:loc_FFF36989
  FFF36965  05607B00          bsr.a   sub_FFF3E4C5  ; XREF OUT: 0xFFF3E4C5:sub_FFF3E4C5
  FFF36969  6101              cmp     #0, r1
  FFF3696B  211E              bne.b   loc_FFF36989  ; XREF OUT: 0xFFF36989:loc_FFF36989
  FFF3696D  FB52A3A80000      mov.l   #byte_A8A3, r5  ; XREF OUT: 0x0000A8A3:byte_A8A3
  FFF36973  F457              btst    #7, [r5].b
  FFF36975  2114              bne.b   loc_FFF36989  ; XREF OUT: 0xFFF36989:loc_FFF36989
  FFF36977  FB525EA80000      mov.l   #byte_A85E, r5  ; XREF OUT: 0x0000A85E:byte_A85E
  FFF3697D  F457              btst    #7, [r5].b
  FFF3697F  1A                bne.s   loc_FFF36989  ; XREF OUT: 0xFFF36989:loc_FFF36989
  FFF36980  05B01E03          bsr.a   sub_FFF68830  ; XREF OUT: 0xFFF68830:sub_FFF68830
  FFF36984  6101              cmp     #0, r1
  FFF36986  1B                bne.s   loc_FFF36989  ; XREF OUT: 0xFFF36989:loc_FFF36989
  FFF36987  6606              mov.l   #0, r6
loc_FFF36989:
  ; XREF IN: 0xFFF368EB(Code_Near_Jump), 0xFFF368F4(Code_Near_Jump), 0xFFF36902(Code_Near_Jump), 0xFFF3690E(Code_Near_Jump), 0xFFF36919(Code_Near_Jump), 0xFFF36920(Code_Near_Jump), 0xFFF36925(Code_Near_Jump), 0xFFF3692A(Code_Near_Jump), ... (+13)
  FFF36989  EF61              mov.l   r6, r1
  FFF3698B  3F6702            rtsd    #8, r6-r7
