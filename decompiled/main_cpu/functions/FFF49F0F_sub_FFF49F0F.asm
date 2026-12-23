; ============================================================================
; Function: sub_FFF49F0F
; Address:  0xFFF49F0F - 0xFFF49FA9 (size=154 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF49A98 (sub_FFF499A6) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF1AF11 (sub_FFF1AF11) [Code_Near_Call]
; ============================================================================

sub_FFF49F0F:
  ; XREF IN: 0xFFF49A98(Code_Near_Call)
  FFF49F0F  6E6B              pushm   r6-r11
  FFF49F11  6080              sub     #8, sp
  FFF49F13  5815              movu.b  [r1], r5
  FFF49F15  FB9EFFFF00        mov.l   #byte_FFFF, r9  ; XREF OUT: 0x0000FFFF:byte_FFFF
  FFF49F1A  EF3B              mov.l   r3, r11
  FFF49F1C  EF2A              mov.l   r2, r10
  FFF49F1E  EF17              mov.l   r1, r7
  FFF49F20  7548FF            mov.l   #-1, r8
  FFF49F23  EF96              mov.l   r9, r6
  FFF49F25  75552F            cmp     #2Fh, r5 ; '/'
  FFF49F28  1D                bne.s   loc_FFF49F2D  ; XREF OUT: 0xFFF49F2D:loc_FFF49F2D
  FFF49F29  6608              mov.l   #0, r8
  FFF49F2B  2E75              bra.b   loc_FFF49FA0  ; XREF OUT: 0xFFF49FA0:loc_FFF49FA0
loc_FFF49F2D:
  ; XREF IN: 0xFFF49F28(Code_Near_Jump)
  FFF49F2D  B1FD              movu.b  7[r7], r5
  FFF49F2F  75552F            cmp     #2Fh, r5 ; '/'
  FFF49F32  216E              bne.b   loc_FFF49FA0  ; XREF OUT: 0xFFF49FA0:loc_FFF49FA0
  FFF49F34  F80430            mov.b   #30h, 8+var_8[sp] ; '0'
  FFF49F37  710101            add     #8+var_7, sp, r1
  FFF49F3A  6633              mov.l   #3, r3
  FFF49F3C  EF72              mov.l   r7, r2
  FFF49F3E  7F8F              smovf
  FFF49F40  EF02              mov.l   sp, r2
  FFF49F42  710104            add     #8+var_4, sp, r1
  FFF49F45  6643              mov.l   #4, r3
  FFF49F47  05CA0FFD          bsr.a   sub_FFF1AF11  ; XREF OUT: 0xFFF1AF11:sub_FFF1AF11
  FFF49F4B  6101              cmp     #0, r1
  FFF49F4D  2117              bne.b   loc_FFF49F64  ; XREF OUT: 0xFFF49F64:loc_FFF49F64
  FFF49F4F  B105              movu.b  8+var_4[sp], r5
  FFF49F51  751564            mul     #64h, r5 ; 'd'
  FFF49F54  490505            add     8+var_3[sp], r5
  FFF49F57  5F56              movu.w  r5, r6
  FFF49F59  76066801          cmp     #168h, r6
  FFF49F5D  2B07              ble.b   loc_FFF49F64  ; XREF OUT: 0xFFF49F64:loc_FFF49F64
  FFF49F5F  FB6EFFFF00        mov.l   #byte_FFFF, r6  ; XREF OUT: 0x0000FFFF:byte_FFFF
loc_FFF49F64:
  ; XREF IN: 0xFFF49F4D(Code_Near_Jump), 0xFFF49F5D(Code_Near_Jump)
  FFF49F64  F80430            mov.b   #30h, 8+var_8[sp] ; '0'
  FFF49F67  710101            add     #8+var_7, sp, r1
  FFF49F6A  717204            add     #4, r7, r2
  FFF49F6D  6633              mov.l   #3, r3
  FFF49F6F  7F8F              smovf
  FFF49F71  EF02              mov.l   sp, r2
  FFF49F73  710104            add     #8+var_4, sp, r1
  FFF49F76  6643              mov.l   #4, r3
  FFF49F78  05990FFD          bsr.a   sub_FFF1AF11  ; XREF OUT: 0xFFF1AF11:sub_FFF1AF11
  FFF49F7C  6101              cmp     #0, r1
  FFF49F7E  210F              bne.b   loc_FFF49F8D  ; XREF OUT: 0xFFF49F8D:loc_FFF49F8D
  FFF49F80  B105              movu.b  8+var_4[sp], r5
  FFF49F82  B10C              movu.b  8+var_3[sp], r4
  FFF49F84  7615E803          mul     #3E8h, r5
  FFF49F88  63A4              mul     #0Ah, r4
  FFF49F8A  FF2954            add     r5, r4, r9
loc_FFF49F8D:
  ; XREF IN: 0xFFF49F7E(Code_Near_Jump)
  FFF49F8D  5F66              movu.w  r6, r6
  FFF49F8F  7706FFFF00        cmp     #0FFFFh, r6
  FFF49F94  200C              beq.b   loc_FFF49FA0  ; XREF OUT: 0xFFF49FA0:loc_FFF49FA0
  FFF49F96  5F99              movu.w  r9, r9
  FFF49F98  7709FFFF00        cmp     #0FFFFh, r9
  FFF49F9D  13                beq.s   loc_FFF49FA0  ; XREF OUT: 0xFFF49FA0:loc_FFF49FA0
  FFF49F9E  6678              mov.l   #7, r8
loc_FFF49FA0:
  ; XREF IN: 0xFFF49F2B(Code_Near_Jump), 0xFFF49F32(Code_Near_Jump), 0xFFF49F94(Code_Near_Jump), 0xFFF49F9D(Code_Near_Jump)
  FFF49FA0  D3A6              mov.w   r6, [r10]
  FFF49FA2  D3B9              mov.w   r9, [r11]
  FFF49FA4  EF81              mov.l   r8, r1
  FFF49FA6  3F6B08            rtsd    #20h, r6-r11
