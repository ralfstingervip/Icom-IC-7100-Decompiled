; ============================================================================
; Function: sub_FFF781EA
; Address:  0xFFF781EA - 0xFFF782BC (size=210 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF60E56 (sub_FFF60E50) [Code_Near_Call]
; Callees (6):
;   -> 0xFFF7A535 (sub_FFF7A535) [Code_Near_Call]
;   -> 0xFFF77D9A (sub_FFF77D9A) [Code_Near_Call]
;   -> 0xFFF778DB (sub_FFF778DB) [Code_Near_Call]
;   -> 0xFFF773E7 (sub_FFF773E7) [Code_Near_Call]
;   -> 0xFFF7741B (sub_FFF7741B) [Code_Near_Call]
;   -> 0xFFF7A54B (sub_FFF7A54B) [Code_Near_Call]
; ============================================================================

sub_FFF781EA:
  ; XREF IN: 0xFFF60E56(Code_Near_Call)
  FFF781EA  6E6D              pushm   r6-r13
  FFF781EC  6080              sub     #8, sp
  FFF781EE  FB42EC2B0000      mov.l   #byte_2BEC, r4  ; XREF OUT: 0x00002BEC:byte_2BEC
  FFF781F4  EC45              mov.l   [r4], r5
  FFF781F6  EF16              mov.l   r1, r6
  FFF781F8  EC51              mov.l   [r5], r1
  FFF781FA  EF3D              mov.l   r3, r13
  FFF781FC  EF2A              mov.l   r2, r10
  FFF781FE  A00D              mov.l   r5, 8+var_4[sp]
  FFF78200  05352300          bsr.a   sub_FFF7A535  ; XREF OUT: 0xFFF7A535:sub_FFF7A535
  FFF78204  EF03              mov.l   sp, r3
  FFF78206  6622              mov.l   #2, r2
  FFF78208  EF61              mov.l   r6, r1
  FFF7820A  3990FB            bsr.w   sub_FFF77D9A  ; XREF OUT: 0xFFF77D9A:sub_FFF77D9A
  FFF7820D  711600            add     #0, r1, r6
  FFF78210  3B9200            bne.w   loc_FFF782A2  ; XREF OUT: 0xFFF782A2:loc_FFF782A2
  FFF78213  EC05              mov.l   8+var_8[sp], r5
  FFF78215  6603              mov.l   #0, r3
  FFF78217  ED5901            mov.l   4[r5], r9
  FFF7821A  6644              mov.l   #4, r4
  FFF7821C  ED9B0D            mov.l   34h[r9], r11
  FFF7821F  EF32              mov.l   r3, r2
  FFF78221  EFB1              mov.l   r11, r1
  FFF78223  39B8F6            bsr.w   sub_FFF778DB  ; XREF OUT: 0xFFF778DB:sub_FFF778DB
  FFF78226  FB6AFFB9          mov.l   #-4601h, r6
  FFF7822A  6101              cmp     #0, r1
  FFF7822C  2176              bne.b   loc_FFF782A2  ; XREF OUT: 0xFFF782A2:loc_FFF782A2
  FFF7822E  EC03              mov.l   8+var_8[sp], r3
  FFF78230  59B646            movu.b  46h[r11], r6
  FFF78233  B83D              movu.w  2[r3], r5
  FFF78235  6614              mov.l   #1, r4
  FFF78237  FD6264            shll    r6, r4
  FFF7823A  7C35              btst    #3, r5
  FFF7823C  15                beq.s   loc_FFF78241  ; XREF OUT: 0xFFF78241:loc_FFF78241
  FFF7823D  E5930502          mov.l   14h[r9], 8[r3]
loc_FFF78241:
  ; XREF IN: 0xFFF7823C(Code_Near_Jump)
  FFF78241  6608              mov.l   #0, r8
  FFF78243  714CFF            add     #-1, r4, r12
loc_FFF78246:
  ; XREF IN: 0xFFF782A0(Code_Near_Jump)
  FFF78246  47D8              cmp     r13, r8
  FFF78248  2867              bge.b   loc_FFF782AF  ; XREF OUT: 0xFFF782AF:loc_FFF782AF
  FFF7824A  EC05              mov.l   8+var_8[sp], r5
  FFF7824C  EF91              mov.l   r9, r1
  FFF7824E  A8D7              mov.l   8[r5], r7
  FFF78250  3997F1            bsr.w   sub_FFF773E7  ; XREF OUT: 0xFFF773E7:sub_FFF773E7
  FFF78253  EDB504            mov.l   10h[r11], r5
  FFF78256  EC04              mov.l   8+var_8[sp], r4
  FFF78258  ED5F06            mov.l   18h[r5], r15
  FFF7825B  B84D              movu.w  2[r4], r5
  FFF7825D  76250020          and     #2000h, r5
  FFF78261  7EA5              push.l  r5
  FFF78263  FF058D            sub     r8, r13, r5
  FFF78266  7EA5              push.l  r5
  FFF78268  FF437C            and     r7, r12, r3
  FFF7826B  FD6167            shar    r6, r7
  FFF7826E  EF72              mov.l   r7, r2
  FFF78270  EFA4              mov.l   r10, r4
  FFF78272  EF91              mov.l   r9, r1
  FFF78274  7F1F              jsr     r15
  FFF78276  6280              add     #8, sp
  FFF78278  EF17              mov.l   r1, r7
  FFF7827A  EF91              mov.l   r9, r1
  FFF7827C  399FF1            bsr.w   sub_FFF7741B  ; XREF OUT: 0xFFF7741B:sub_FFF7741B
  FFF7827F  6107              cmp     #0, r7
  FFF78281  2A13              bgt.b   loc_FFF78294  ; XREF OUT: 0xFFF78294:loc_FFF78294
  FFF78283  7607EFB9          cmp     #-4611h, r7
  FFF78287  1D                bne.s   loc_FFF7828C  ; XREF OUT: 0xFFF7828C:loc_FFF7828C
  FFF78288  6108              cmp     #0, r8
  FFF7828A  2125              bne.b   loc_FFF782AF  ; XREF OUT: 0xFFF782AF:loc_FFF782AF
loc_FFF7828C:
  ; XREF IN: 0xFFF78287(Code_Near_Jump)
  FFF7828C  6107              cmp     #0, r7
  FFF7828E  2021              beq.b   loc_FFF782AF  ; XREF OUT: 0xFFF782AF:loc_FFF782AF
  FFF78290  EF76              mov.l   r7, r6
  FFF78292  2E10              bra.b   loc_FFF782A2  ; XREF OUT: 0xFFF782A2:loc_FFF782A2
loc_FFF78294:
  ; XREF IN: 0xFFF78281(Code_Near_Jump)
  FFF78294  EC04              mov.l   8+var_8[sp], r4
  FFF78296  4B7A              add     r7, r10
  FFF78298  A8C5              mov.l   8[r4], r5
  FFF7829A  4B78              add     r7, r8
  FFF7829C  4B75              add     r7, r5
  FFF7829E  A0C5              mov.l   r5, 8[r4]
  FFF782A0  2EA6              bra.b   loc_FFF78246  ; XREF OUT: 0xFFF78246:loc_FFF78246
loc_FFF782A2:
  ; XREF IN: 0xFFF78210(Code_Near_Jump), 0xFFF7822C(Code_Near_Jump), 0xFFF78292(Code_Near_Jump)
  FFF782A2  A80D              mov.l   8+var_4[sp], r5
  FFF782A4  EC51              mov.l   [r5], r1
  FFF782A6  05A52200          bsr.a   sub_FFF7A54B  ; XREF OUT: 0xFFF7A54B:sub_FFF7A54B
  FFF782AA  EF61              mov.l   r6, r1
  FFF782AC  3F6D0A            rtsd    #28h, r6-r13 ; '('
loc_FFF782AF:
  ; XREF IN: 0xFFF78248(Code_Near_Jump), 0xFFF7828A(Code_Near_Jump), 0xFFF7828E(Code_Near_Jump)
  FFF782AF  A80D              mov.l   8+var_4[sp], r5
  FFF782B1  EC51              mov.l   [r5], r1
  FFF782B3  05982200          bsr.a   sub_FFF7A54B  ; XREF OUT: 0xFFF7A54B:sub_FFF7A54B
  FFF782B7  EF81              mov.l   r8, r1
  FFF782B9  3F6D0A            rtsd    #28h, r6-r13
