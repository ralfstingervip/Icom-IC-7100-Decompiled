; ============================================================================
; Function: isr_vec_161
; Address:  0xFFF45673 - 0xFFF45760 (size=237 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF00284 (non-func) [Code_Near_Jump]
; Callees (4):
;   -> 0xFFF01F95 (sub_FFF01F95) [Code_Near_Call]
;   -> 0xFFF455FB (sub_FFF455FB) [Code_Near_Call]
;   -> 0xFFF45760 (sub_FFF45760) [Code_Near_Call]
;   -> 0xFFF455E0 (sub_FFF455E0) [Code_Near_Call]
; ============================================================================

isr_vec_161:
  ; XREF IN: 0xFFF00284(Code_Near_Jump)
  FFF45673  7EA6              push.l  r6
  FFF45675  6040              sub     #4, sp
  FFF45677  FB6272370000      mov.l   #byte_3772, r6  ; XREF OUT: 0x00003772:byte_3772
  FFF4567D  596165            movu.b  65h[r6], r1
  FFF45680  0515C9FB          bsr.a   sub_FFF01F95  ; XREF OUT: 0xFFF01F95:sub_FFF01F95
  FFF45684  FB4E007008        mov.l   #ICU_IR_BASE, r4  ; XREF OUT: 0x00087000:ICU_IR_BASE
  FFF45689  C301              mov.b   r1, 4+var_4[sp]
  FFF4568B  5E45E308          movu.w  11C6h[r4], r5
  FFF4568F  FB3E07C008        mov.l   #byte_8C007, r3  ; XREF OUT: 0x0008C007:byte_8C007
  FFF45694  72552C02          add     #22Ch, r5, r5
  FFF45698  DB45E408          mov.w   r5, 11C8h[r4]
  FFF4569C  F148A1            bclr    #0, 0A1h[r4].b
  FFF4569F  F13320            bset    #3, 20h[r3].b
  FFF456A2  596562            movu.b  62h[r6], r5
  FFF456A5  6105              cmp     #0, r5
  FFF456A7  2166              bne.b   loc_FFF4570D  ; XREF OUT: 0xFFF4570D:loc_FFF4570D
  FFF456A9  B8E4              movu.w  4[r6], r4
  FFF456AB  6104              cmp     #0, r4
  FFF456AD  2A24              bgt.b   loc_FFF456D1  ; XREF OUT: 0xFFF456D1:loc_FFF456D1
  FFF456AF  5805              movu.b  4+var_4[sp], r5
  FFF456B1  7555FF            cmp     #-1, r5
  FFF456B4  2066              beq.b   loc_FFF4571A  ; XREF OUT: 0xFFF4571A:loc_FFF4571A
  FFF456B6  5805              movu.b  4+var_4[sp], r5
  FFF456B8  F9646300          mov.b   #0, 63h[r6]
  FFF456BC  6105              cmp     #0, r5
  FFF456BE  2049              beq.b   loc_FFF45707  ; XREF OUT: 0xFFF45707:loc_FFF45707
  FFF456C0  5805              movu.b  4+var_4[sp], r5
  FFF456C2  755530            cmp     #30h, r5 ; '0'
  FFF456C5  2442              bgtu.b  loc_FFF45707  ; XREF OUT: 0xFFF45707:loc_FFF45707
  FFF456C7  5804              movu.b  4+var_4[sp], r4
  FFF456C9  3D62FF            mov.w   #-1, 4[r6]
  FFF456CC  D76430            mov.w   r4, 60h[r6]
  FFF456CF  2E4B              bra.b   loc_FFF4571A  ; XREF OUT: 0xFFF4571A:loc_FFF4571A
loc_FFF456D1:
  ; XREF IN: 0xFFF456AD(Code_Near_Jump)
  FFF456D1  7554FF            cmp     #-1, r4
  FFF456D4  1C                bne.s   loc_FFF456D8  ; XREF OUT: 0xFFF456D8:loc_FFF456D8
  FFF456D5  6604              mov.l   #0, r4
  FFF456D7  0E                bra.s   loc_FFF456DD  ; XREF OUT: 0xFFF456DD:loc_FFF456DD
loc_FFF456D8:
  ; XREF IN: 0xFFF456D4(Code_Near_Jump)
  FFF456D8  75542D            cmp     #2Dh, r4 ; '-'
  FFF456DB  280D              bge.b   loc_FFF456E8  ; XREF OUT: 0xFFF456E8:loc_FFF456E8
loc_FFF456DD:
  ; XREF IN: 0xFFF456D7(Code_Near_Jump)
  FFF456DD  5803              movu.b  4+var_4[sp], r3
  FFF456DF  FB5278370000      mov.l   #byte_3778, r5  ; XREF OUT: 0x00003778:byte_3778
  FFF456E5  FE0453            mov.b   r3, [r4, r5]
loc_FFF456E8:
  ; XREF IN: 0xFFF456DB(Code_Near_Jump)
  FFF456E8  6214              add     #1, r4
  FFF456EA  90E4              mov.w   r4, 4[r6]
  FFF456EC  5F44              movu.w  r4, r4
  FFF456EE  06C56430          cmp     60h[r6].uw, r4
  FFF456F2  2128              bne.b   loc_FFF4571A  ; XREF OUT: 0xFFF4571A:loc_FFF4571A
  FFF456F4  5805              movu.b  4+var_4[sp], r5
  FFF456F6  7555FF            cmp     #-1, r5
  FFF456F9  210E              bne.b   loc_FFF45707  ; XREF OUT: 0xFFF45707:loc_FFF45707
  FFF456FB  3900FF            bsr.w   sub_FFF455FB  ; XREF OUT: 0xFFF455FB:sub_FFF455FB
  FFF456FE  6101              cmp     #0, r1
  FFF45700  2117              bne.b   loc_FFF45717  ; XREF OUT: 0xFFF45717:loc_FFF45717
  FFF45702  395E00            bsr.w   sub_FFF45760  ; XREF OUT: 0xFFF45760:sub_FFF45760
  FFF45705  2E12              bra.b   loc_FFF45717  ; XREF OUT: 0xFFF45717:loc_FFF45717
loc_FFF45707:
  ; XREF IN: 0xFFF456BE(Code_Near_Jump), 0xFFF456C5(Code_Near_Jump), 0xFFF456F9(Code_Near_Jump)
  FFF45707  F9646201          mov.b   #1, 62h[r6]
  FFF4570B  2E0F              bra.b   loc_FFF4571A  ; XREF OUT: 0xFFF4571A:loc_FFF4571A
loc_FFF4570D:
  ; XREF IN: 0xFFF456A7(Code_Near_Jump)
  FFF4570D  5805              movu.b  4+var_4[sp], r5
  FFF4570F  7555FF            cmp     #-1, r5
  FFF45712  18                bne.s   loc_FFF4571A  ; XREF OUT: 0xFFF4571A:loc_FFF4571A
  FFF45713  F9646200          mov.b   #0, 62h[r6]
loc_FFF45717:
  ; XREF IN: 0xFFF45700(Code_Near_Jump), 0xFFF45705(Code_Near_Jump)
  FFF45717  3D6200            mov.w   #0, 4[r6]
loc_FFF4571A:
  ; XREF IN: 0xFFF456B4(Code_Near_Jump), 0xFFF456CF(Code_Near_Jump), 0xFFF456F2(Code_Near_Jump), 0xFFF4570B(Code_Near_Jump), 0xFFF45712(Code_Near_Jump)
  FFF4571A  B86D              movu.w  2[r6], r5
  FFF4571C  6105              cmp     #0, r5
  FFF4571E  2A0E              bgt.b   loc_FFF4572C  ; XREF OUT: 0xFFF4572C:loc_FFF4572C
  FFF45720  596562            movu.b  62h[r6], r5
  FFF45723  6105              cmp     #0, r5
  FFF45725  1F                bne.s   loc_FFF4572C  ; XREF OUT: 0xFFF4572C:loc_FFF4572C
  FFF45726  B8E5              movu.w  4[r6], r5
  FFF45728  6105              cmp     #0, r5
  FFF4572A  2B2C              ble.b   loc_FFF45756  ; XREF OUT: 0xFFF45756:loc_FFF45756
loc_FFF4572C:
  ; XREF IN: 0xFFF4571E(Code_Near_Jump), 0xFFF45725(Code_Near_Jump)
  FFF4572C  FB3E07C008        mov.l   #byte_8C007, r3  ; XREF OUT: 0x0008C007:byte_8C007
  FFF45731  F13B20            bclr    #3, 20h[r3].b
  FFF45734  B86C              movu.w  2[r6], r4
  FFF45736  7545FF            mov.l   #-1, r5
  FFF45739  6104              cmp     #0, r4
  FFF4573B  2B15              ble.b   loc_FFF45750  ; XREF OUT: 0xFFF45750:loc_FFF45750
  FFF4573D  6014              sub     #1, r4
  FFF4573F  906C              mov.w   r4, 2[r6]
  FFF45741  5C64              movu.w  [r6], r4
  FFF45743  FB322DDC0000      mov.l   #byte_DC2D, r3  ; XREF OUT: 0x0000DC2D:byte_DC2D
  FFF45749  FEC435            movu.b  [r4, r3], r5
  FFF4574C  6214              add     #1, r4
  FFF4574E  D364              mov.w   r4, [r6]
loc_FFF45750:
  ; XREF IN: 0xFFF4573B(Code_Near_Jump)
  FFF45750  C76565            mov.b   r5, 65h[r6]
  FFF45753  3F6602            rtsd    #8, r6-r6
loc_FFF45756:
  ; XREF IN: 0xFFF4572A(Code_Near_Jump)
  FFF45756  F9646400          mov.b   #0, 64h[r6]
  FFF4575A  3986FE            bsr.w   sub_FFF455E0  ; XREF OUT: 0xFFF455E0:sub_FFF455E0
  FFF4575D  3F6602            rtsd    #8, r6-r6
