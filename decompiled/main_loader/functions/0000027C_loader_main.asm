; ============================================================================
; Function: loader_main
; Address:  0x0000027C - 0x00000320 (size=164 bytes, chunks=1)
; Callees (1):
;   -> 0x00000359 (cmd_dispatch) [Code_Near_Call]
; ============================================================================

loader_main:
  0000027C  7200F4FE          add     #-10Ch, sp, sp
  00000280  6605              mov.l   #0, r5
  00000282  CB050801          mov.b   r5, 10Ch+var_4[sp]
  00000286  CB050401          mov.b   r5, 10Ch+var_8[sp]
  0000028A  EF17              mov.l   r1, r7
  0000028C  EF26              mov.l   r2, r6
loc_28E:
  ; XREF IN: 0x000002DB(Code_Near_Jump), 0x000002F3(Code_Near_Jump)
  0000028E  6612              mov.l   #1, r2
  00000290  6603              mov.l   #0, r3
  00000292  7101FF            add     #10Ch+var_10D, sp, r1
loc_295:
  ; XREF IN: 0x000002E4(Code_Near_Jump), 0x000002FB(Code_Near_Jump), 0x00000305(Code_Near_Jump), 0x00000315(Code_Near_Jump)
  00000295  FB4E03C008        mov.l   #PORT3_BASE, r4  ; XREF OUT: 0x0008C003:PORT3_BASE
loc_29A:
  ; XREF IN: 0x000002C0(Code_Near_Jump), 0x0000031D(Code_Near_Jump)
  0000029A  F54440            btst    #4, 40h[r4].b
  0000029D  2116              bne.b   loc_2B3  ; XREF OUT: 0x000002B3:loc_2B3
  0000029F  FB5E288008        mov.l   #WDT_TCSR_WINA, r5  ; XREF OUT: 0x00088028:WDT_TCSR_WINA
  000002A4  F859FFA5          mov.w   #-5A01h, [r5]
  000002A8  F859FE5A          mov.w   #5AFEh, [r5]
  000002AC  F959015F5A        mov.w   #5A5Fh, 2[r5]
loc_2B1:
  ; XREF IN: 0x000002B1(Code_Near_Jump)
  000002B1  2E00              bra.b   loc_2B1  ; XREF OUT: 0x000002B1:loc_2B1
loc_2B3:
  ; XREF IN: 0x0000029D(Code_Near_Jump)
  000002B3  FBFE288008        mov.l   #WDT_TCSR_WINA, r15  ; XREF OUT: 0x00088028:WDT_TCSR_WINA
  000002B8  5AF52C02          movu.b  22Ch[r15], r5
  000002BC  FD74C578          tst     #78h, r5 ; 'x'
  000002C0  20DA              beq.b   loc_29A  ; XREF OUT: 0x0000029A:loc_29A
  000002C2  FD74C560          tst     #60h, r5 ; '`'
  000002C6  2052              beq.b   loc_318  ; XREF OUT: 0x00000318:loc_318
  000002C8  5AF42D02          movu.b  22Dh[r15], r4
  000002CC  FF2576            add     r7, r6, r5
  000002CF  FC3754            xor     r5, r4
  000002D2  EF47              mov.l   r4, r7
  000002D4  5B44              movu.b  r4, r4
  000002D6  6216              add     #1, r6
  000002D8  7554FE            cmp     #-2, r4
  000002DB  20B3              beq.b   loc_28E  ; XREF OUT: 0x0000028E:loc_28E
  000002DD  7554FD            cmp     #-3, r4
  000002E0  2115              bne.b   loc_2F5  ; XREF OUT: 0x000002F5:loc_2F5
  000002E2  6112              cmp     #1, r2
  000002E4  25B1              bleu.b  loc_295  ; XREF OUT: 0x00000295:loc_295
  000002E6  EF01              mov.l   sp, r1
  000002E8  72030401          add     #10Ch+var_8, sp, r3
  000002EC  72040801          add     #10Ch+var_4, sp, r4
  000002F0  396900            bsr.w   cmd_dispatch  ; XREF OUT: 0x00000359:cmd_dispatch
  000002F3  2E9B              bra.b   loc_28E  ; XREF OUT: 0x0000028E:loc_28E
loc_2F5:
  ; XREF IN: 0x000002E0(Code_Near_Jump)
  000002F5  7554FF            cmp     #-1, r4
  000002F8  1D                bne.s   loc_2FD  ; XREF OUT: 0x000002FD:loc_2FD
  000002F9  6613              mov.l   #1, r3
  000002FB  2E9A              bra.b   loc_295  ; XREF OUT: 0x00000295:loc_295
loc_2FD:
  ; XREF IN: 0x000002F8(Code_Near_Jump)
  000002FD  76020401          cmp     #104h, r2
  00000301  2506              bleu.b  loc_307  ; XREF OUT: 0x00000307:loc_307
  00000303  6612              mov.l   #1, r2
  00000305  2E90              bra.b   loc_295  ; XREF OUT: 0x00000295:loc_295
loc_307:
  ; XREF IN: 0x00000301(Code_Near_Jump)
  00000307  6103              cmp     #0, r3
  00000309  15                beq.s   loc_30E  ; XREF OUT: 0x0000030E:loc_30E
  0000030A  7634F000          or      #0F0h, r4
loc_30E:
  ; XREF IN: 0x00000309(Code_Near_Jump)
  0000030E  FE0214            mov.b   r4, [r2, r1]
  00000311  6212              add     #1, r2
  00000313  6603              mov.l   #0, r3
  00000315  3880FF            bra.w   loc_295  ; XREF OUT: 0x00000295:loc_295
loc_318:
  ; XREF IN: 0x000002C6(Code_Near_Jump)
  00000318  FAF42C02C4        mov.b   #-3Ch, 22Ch[r15]
  0000031D  387DFF            bra.w   loc_29A  ; XREF OUT: 0x0000029A:loc_29A
