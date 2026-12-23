; ============================================================================
; Function: sub_FFF737F4
; Address:  0xFFF737F4 - 0xFFF738C0 (size=204 bytes, chunks=1)
; Callees (6):
;   -> 0xFFF77EE7 (sub_FFF77EE7) [Code_Near_Call]
;   -> 0xFFF736DD (sub_FFF736DD) [Code_Near_Call]
;   -> 0xFFF72771 (sub_FFF72771) [Code_Near_Call]
;   -> 0xFFF77924 (sub_FFF77924) [Code_Near_Call]
;   -> 0xFFF7A57D (sub_FFF7A57D) [Code_Near_Call]
;   -> 0xFFF772ED (sub_FFF772ED) [Code_Near_Call]
; ============================================================================

sub_FFF737F4:
  ; XREF IN: 0xFFF87DE4(Data_Offset)
  FFF737F4  6E6D              pushm   r6-r13
  FFF737F6  7100EC            add     #-14h, sp, sp
  FFF737F9  ED1C0D            mov.l   34h[r1], r12
  FFF737FC  EF4D              mov.l   r4, r13
  FFF737FE  EF3B              mov.l   r3, r11
  FFF73800  EF29              mov.l   r2, r9
  FFF73802  EF18              mov.l   r1, r8
  FFF73804  EDCA1E            mov.l   78h[r12], r10
  FFF73807  05E04600          bsr.a   sub_FFF77EE7  ; XREF OUT: 0xFFF77EE7:sub_FFF77EE7
  FFF7380B  ED0F0E            mov.l   14h+arg_0[sp], r15
  FFF7380E  610F              cmp     #0, r15
  FFF73810  2A05              bgt.b   loc_FFF73815  ; XREF OUT: 0xFFF73815:loc_FFF73815
  FFF73812  38A600            bra.w   loc_FFF738B8  ; XREF OUT: 0xFFF738B8:loc_FFF738B8
loc_FFF73815:
  ; XREF IN: 0xFFF73810(Code_Near_Jump)
  FFF73815  EDA422            mov.l   88h[r10], r4
  FFF73818  5885              movu.b  [r8], r5
  FFF7381A  EF47              mov.l   r4, r7
  FFF7381C  6115              cmp     #1, r5
  FFF7381E  211F              bne.b   loc_FFF7383D  ; XREF OUT: 0xFFF7383D:loc_FFF7383D
  FFF73820  ED8205            mov.l   14h[r8], r2
  FFF73823  EDA51E            mov.l   78h[r10], r5
  FFF73826  EF23              mov.l   r2, r3
  FFF73828  FD6153            shar    r5, r3
  FFF7382B  4793              cmp     r9, r3
  FFF7382D  2205              bgeu.b  loc_FFF73832  ; XREF OUT: 0xFFF73832:loc_FFF73832
  FFF7382F  388900            bra.w   loc_FFF738B8  ; XREF OUT: 0xFFF738B8:loc_FFF738B8
loc_FFF73832:
  ; XREF IN: 0xFFF7382D(Code_Near_Jump)
  FFF73832  4793              cmp     r9, r3
  FFF73834  19                bne.s   loc_FFF7383D  ; XREF OUT: 0xFFF7383D:loc_FFF7383D
  FFF73835  6017              sub     #1, r7
  FFF73837  5327              and     r2, r7
  FFF73839  477B              cmp     r7, r11
  FFF7383B  287D              bge.b   loc_FFF738B8  ; XREF OUT: 0xFFF738B8:loc_FFF738B8
loc_FFF7383D:
  ; XREF IN: 0xFFF7381E(Code_Near_Jump), 0xFFF73834(Code_Near_Jump)
  FFF7383D  AB8D              mov.l   14h+arg_4[sp], r5
  FFF7383F  7CD5              btst    #0Dh, r5
  FFF73841  2024              beq.b   loc_FFF73865  ; XREF OUT: 0xFFF73865:loc_FFF73865
  FFF73843  610B              cmp     #0, r11
  FFF73845  2120              bne.b   loc_FFF73865  ; XREF OUT: 0xFFF73865:loc_FFF73865
  FFF73847  4747              cmp     r4, r7
  FFF73849  211C              bne.b   loc_FFF73865  ; XREF OUT: 0xFFF73865:loc_FFF73865
  FFF7384B  477F              cmp     r7, r15
  FFF7384D  2918              blt.b   loc_FFF73865  ; XREF OUT: 0xFFF73865:loc_FFF73865
  FFF7384F  6615              mov.l   #1, r5
  FFF73851  7EA5              push.l  r5
  FFF73853  EF81              mov.l   r8, r1
  FFF73855  EF92              mov.l   r9, r2
  FFF73857  EFD3              mov.l   r13, r3
  FFF73859  EFF4              mov.l   r15, r4
  FFF7385B  3982FE            bsr.w   sub_FFF736DD  ; XREF OUT: 0xFFF736DD:sub_FFF736DD
  FFF7385E  6240              add     #4, sp
  FFF73860  711600            add     #0, r1, r6
  FFF73863  2152              bne.b   loc_FFF738B5  ; XREF OUT: 0xFFF738B5:loc_FFF738B5
loc_FFF73865:
  ; XREF IN: 0xFFF73841(Code_Near_Jump), 0xFFF73845(Code_Near_Jump), 0xFFF73849(Code_Near_Jump), 0xFFF7384D(Code_Near_Jump)
  FFF73865  EF03              mov.l   sp, r3
  FFF73867  EF81              mov.l   r8, r1
  FFF73869  EF92              mov.l   r9, r2
  FFF7386B  3906EF            bsr.w   sub_FFF72771  ; XREF OUT: 0xFFF72771:sub_FFF72771
  FFF7386E  6101              cmp     #0, r1
  FFF73870  294D              blt.b   loc_FFF738BD  ; XREF OUT: 0xFFF738BD:loc_FFF738BD
  FFF73872  EC02              mov.l   14h+var_14[sp], r2
  FFF73874  7502FF            cmp     #-1, r2
  FFF73877  2041              beq.b   loc_FFF738B8  ; XREF OUT: 0xFFF738B8:loc_FFF738B8
  FFF73879  710504            add     #14h+var_10, sp, r5
  FFF7387C  7EA5              push.l  r5
  FFF7387E  EDA422            mov.l   88h[r10], r4
  FFF73881  6623              mov.l   #2, r3
  FFF73883  EFC1              mov.l   r12, r1
  FFF73885  059F4000          bsr.a   sub_FFF77924  ; XREF OUT: 0xFFF77924:sub_FFF77924
  FFF73889  6240              add     #4, sp
  FFF7388B  711600            add     #0, r1, r6
  FFF7388E  2927              blt.b   loc_FFF738B5  ; XREF OUT: 0xFFF738B5:loc_FFF738B5
  FFF73890  FC1776            min     r7, r6
  FFF73893  43B6              sub     r11, r6
  FFF73895  6106              cmp     #0, r6
  FFF73897  2A06              bgt.b   loc_FFF7389D  ; XREF OUT: 0xFFF7389D:loc_FFF7389D
  FFF73899  6606              mov.l   #0, r6
  FFF7389B  2E13              bra.b   loc_FFF738AE  ; XREF OUT: 0xFFF738AE:loc_FFF738AE
loc_FFF7389D:
  ; XREF IN: 0xFFF73897(Code_Near_Jump)
  FFF7389D  AB83              mov.l   14h+arg_0[sp], r3
  FFF7389F  A882              mov.l   14h+var_C[sp], r2
  FFF738A1  FC1763            min     r6, r3
  FFF738A4  4BB2              add     r11, r2
  FFF738A6  EFD1              mov.l   r13, r1
  FFF738A8  05D56C00          bsr.a   sub_FFF7A57D  ; XREF OUT: 0xFFF7A57D:sub_FFF7A57D
  FFF738AC  EF16              mov.l   r1, r6
loc_FFF738AE:
  ; XREF IN: 0xFFF7389B(Code_Near_Jump)
  FFF738AE  710104            add     #14h+var_10, sp, r1
  FFF738B1  053C3A00          bsr.a   sub_FFF772ED  ; XREF OUT: 0xFFF772ED:sub_FFF772ED
loc_FFF738B5:
  ; XREF IN: 0xFFF73863(Code_Near_Jump), 0xFFF7388E(Code_Near_Jump)
  FFF738B5  EF61              mov.l   r6, r1
  FFF738B7  0E                bra.s   loc_FFF738BD  ; XREF OUT: 0xFFF738BD:loc_FFF738BD
loc_FFF738B8:
  ; XREF IN: 0xFFF73812(Code_Near_Jump), 0xFFF7382F(Code_Near_Jump), 0xFFF7383B(Code_Near_Jump), 0xFFF73877(Code_Near_Jump)
  FFF738B8  6601              mov.l   #0, r1
  FFF738BA  3F6D0D            rtsd    #34h, r6-r13 ; '4'
loc_FFF738BD:
  ; XREF IN: 0xFFF73870(Code_Near_Jump), 0xFFF738B7(Code_Near_Jump)
  FFF738BD  3F6D0D            rtsd    #34h, r6-r13
