; ============================================================================
; Function: sub_FFF243AA
; Address:  0xFFF243AA - 0xFFF24496 (size=236 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF28EAE (sub_FFF28C7C) [Code_Near_Call]
; Callees (5):
;   -> 0xFFF24EDF (sub_FFF24EDF) [Code_Near_Call]
;   -> 0xFFF05BD0 (sub_FFF05BD0) [Code_Near_Call]
;   -> 0xFFF68CCA (sub_FFF68CCA) [Code_Near_Call]
;   -> 0xFFF1CF3E (sub_FFF1CF3E) [Code_Near_Jump]
;   -> 0xFFF24F2D (sub_FFF24F2D) [Code_Near_Jump]
; ============================================================================

sub_FFF243AA:
  ; XREF IN: 0xFFF28EAE(Code_Near_Call)
  FFF243AA  6040              sub     #4, sp
  FFF243AC  FB4202AB0000      mov.l   #byte_AB02, r4  ; XREF OUT: 0x0000AB02:byte_AB02
  FFF243B2  F447              btst    #7, [r4].b
  FFF243B4  3BA500            bne.w   loc_FFF24459  ; XREF OUT: 0xFFF24459:loc_FFF24459
  FFF243B7  FB52A8D50000      mov.l   #byte_D5A8, r5  ; XREF OUT: 0x0000D5A8:byte_D5A8
  FFF243BD  F457              btst    #7, [r5].b
  FFF243BF  3B9A00            bne.w   loc_FFF24459  ; XREF OUT: 0xFFF24459:loc_FFF24459
  FFF243C2  FB42B3C20000      mov.l   #byte_C2B3, r4  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF243C8  594588            movu.b  88h[r4], r5
  FFF243CB  6105              cmp     #0, r5
  FFF243CD  3AC600            beq.w   loc_FFF24493  ; XREF OUT: 0xFFF24493:loc_FFF24493
  FFF243D0  FB2261DA0000      mov.l   #byte_DA61, r2  ; XREF OUT: 0x0000DA61:byte_DA61
  FFF243D6  B324              movu.b  0Ch[r2], r4
  FFF243D8  61A4              cmp     #0Ah, r4
  FFF243DA  2363              bltu.b  loc_FFF2443D  ; XREF OUT: 0xFFF2443D:loc_FFF2443D
  FFF243DC  FB42B3C20000      mov.l   #byte_C2B3, r4  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF243E2  594588            movu.b  88h[r4], r5
  FFF243E5  FB32D0C9F8FF      mov.l   #unk_FFF8C9D0, r3  ; XREF OUT: 0xFFF8C9D0:unk_FFF8C9D0
  FFF243EB  FED534            movu.w  [r5, r3], r4
  FFF243EE  D304              mov.w   r4, 4+var_4[sp]
  FFF243F0  7FB8              clrpsw  i
loc_FFF243F2:
  ; XREF IN: 0xFFF243F7(Code_Near_Jump)
  FFF243F2  FD6A05            mvfc    psw, r5
  FFF243F5  7D05              btst    #10h, r5
  FFF243F7  21FB              bne.b   loc_FFF243F2  ; XREF OUT: 0xFFF243F2:loc_FFF243F2
  FFF243F9  B325              movu.b  0Ch[r2], r5
  FFF243FB  60A5              sub     #0Ah, r5
  FFF243FD  8325              mov.b   r5, 0Ch[r2]
  FFF243FF  7FA8              setpsw  i
  FFF24401  FB4216340000      mov.l   #byte_3416, r4  ; XREF OUT: 0x00003416:byte_3416
  FFF24407  5C43              movu.w  [r4], r3
  FFF24409  6213              add     #1, r3
  FFF2440B  5F33              movu.w  r3, r3
  FFF2440D  D343              mov.w   r3, [r4]
  FFF2440F  5C04              movu.w  4+var_4[sp], r4
  FFF24411  4743              cmp     r4, r3
  FFF24413  290D              blt.b   loc_FFF24420  ; XREF OUT: 0xFFF24420:loc_FFF24420
  FFF24415  FB4201AB0000      mov.l   #byte_AB01, r4  ; XREF OUT: 0x0000AB01:byte_AB01
  FFF2441B  F84401            mov.b   #1, [r4]
  FFF2441E  2E1F              bra.b   loc_FFF2443D  ; XREF OUT: 0xFFF2443D:loc_FFF2443D
loc_FFF24420:
  ; XREF IN: 0xFFF24413(Code_Near_Jump)
  FFF24420  4334              sub     r3, r4
  FFF24422  61A4              cmp     #0Ah, r4
  FFF24424  2A19              bgt.b   loc_FFF2443D  ; XREF OUT: 0xFFF2443D:loc_FFF2443D
  FFF24426  6602              mov.l   #0, r2
  FFF24428  FB42FCAE0000      mov.l   #byte_AEFC, r4  ; XREF OUT: 0x0000AEFC:byte_AEFC
  FFF2442E  C342              mov.b   r2, [r4]
  FFF24430  6651              mov.l   #5, r1
  FFF24432  05AD0A00          bsr.a   sub_FFF24EDF  ; XREF OUT: 0xFFF24EDF:sub_FFF24EDF
  FFF24436  754113            mov.l   #13h, r1
  FFF24439  059717FE          bsr.a   sub_FFF05BD0  ; XREF OUT: 0xFFF05BD0:sub_FFF05BD0
loc_FFF2443D:
  ; XREF IN: 0xFFF243DA(Code_Near_Jump), 0xFFF2441E(Code_Near_Jump), 0xFFF24424(Code_Near_Jump)
  FFF2443D  FB4201AB0000      mov.l   #byte_AB01, r4  ; XREF OUT: 0x0000AB01:byte_AB01
  FFF24443  5845              movu.b  [r4], r5
  FFF24445  6105              cmp     #0, r5
  FFF24447  204C              beq.b   loc_FFF24493  ; XREF OUT: 0xFFF24493:loc_FFF24493
  FFF24449  05814804          bsr.a   sub_FFF68CCA  ; XREF OUT: 0xFFF68CCA:sub_FFF68CCA
  FFF2444D  6101              cmp     #0, r1
  FFF2444F  2144              bne.b   loc_FFF24493  ; XREF OUT: 0xFFF24493:loc_FFF24493
  FFF24451  6601              mov.l   #0, r1
  FFF24453  6240              add     #4, sp
  FFF24455  04E98AFF          bra.a   sub_FFF1CF3E  ; XREF OUT: 0xFFF1CF3E:sub_FFF1CF3E
loc_FFF24459:
  ; XREF IN: 0xFFF243B4(Code_Near_Jump), 0xFFF243BF(Code_Near_Jump)
  FFF24459  FB5261DA0000      mov.l   #byte_DA61, r5  ; XREF OUT: 0x0000DA61:byte_DA61
  FFF2445F  F04F              bclr    #7, [r4].b
  FFF24461  3C5C00            mov.b   #0, 0Ch[r5]
  FFF24464  6605              mov.l   #0, r5
  FFF24466  FB4201AB0000      mov.l   #byte_AB01, r4  ; XREF OUT: 0x0000AB01:byte_AB01
  FFF2446C  C345              mov.b   r5, [r4]
  FFF2446E  FB4216340000      mov.l   #byte_3416, r4  ; XREF OUT: 0x00003416:byte_3416
  FFF24474  D345              mov.w   r5, [r4]
  FFF24476  FB42FAAE0000      mov.l   #byte_AEFA, r4  ; XREF OUT: 0x0000AEFA:byte_AEFA
  FFF2447C  5845              movu.b  [r4], r5
  FFF2447E  6155              cmp     #5, r5
  FFF24480  2113              bne.b   loc_FFF24493  ; XREF OUT: 0xFFF24493:loc_FFF24493
  FFF24482  FB42FCAE0000      mov.l   #byte_AEFC, r4  ; XREF OUT: 0x0000AEFC:byte_AEFC
  FFF24488  5845              movu.b  [r4], r5
  FFF2448A  6105              cmp     #0, r5
  FFF2448C  1F                bne.s   loc_FFF24493  ; XREF OUT: 0xFFF24493:loc_FFF24493
  FFF2448D  6240              add     #4, sp
  FFF2448F  049E0A00          bra.a   sub_FFF24F2D  ; XREF OUT: 0xFFF24F2D:sub_FFF24F2D
loc_FFF24493:
  ; XREF IN: 0xFFF243CD(Code_Near_Jump), 0xFFF24447(Code_Near_Jump), 0xFFF2444F(Code_Near_Jump), 0xFFF24480(Code_Near_Jump), 0xFFF2448C(Code_Near_Jump)
  FFF24493  6240              add     #4, sp
  FFF24495  02                rts
