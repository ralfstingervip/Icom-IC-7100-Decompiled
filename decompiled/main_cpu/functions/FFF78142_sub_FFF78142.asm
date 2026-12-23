; ============================================================================
; Function: sub_FFF78142
; Address:  0xFFF78142 - 0xFFF781EA (size=168 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF60DF2 (sub_FFF60DEC) [Code_Near_Call]
;   <- 0xFFF60E10 (sub_FFF60DFF) [Code_Near_Call]
; Callees (5):
;   -> 0xFFF7A535 (sub_FFF7A535) [Code_Near_Call]
;   -> 0xFFF77D9A (sub_FFF77D9A) [Code_Near_Call]
;   -> 0xFFF773E7 (sub_FFF773E7) [Code_Near_Call]
;   -> 0xFFF7741B (sub_FFF7741B) [Code_Near_Call]
;   -> 0xFFF7A54B (sub_FFF7A54B) [Code_Near_Call]
; ============================================================================

sub_FFF78142:
  ; XREF IN: 0xFFF60DF2(Code_Near_Call), 0xFFF60E10(Code_Near_Call)
  FFF78142  6E6D              pushm   r6-r13
  FFF78144  6080              sub     #8, sp
  FFF78146  FB42EC2B0000      mov.l   #byte_2BEC, r4  ; XREF OUT: 0x00002BEC:byte_2BEC
  FFF7814C  EC45              mov.l   [r4], r5
  FFF7814E  EF16              mov.l   r1, r6
  FFF78150  EC51              mov.l   [r5], r1
  FFF78152  EF3D              mov.l   r3, r13
  FFF78154  EF2B              mov.l   r2, r11
  FFF78156  A00D              mov.l   r5, 8+var_4[sp]
  FFF78158  05DD2300          bsr.a   sub_FFF7A535  ; XREF OUT: 0xFFF7A535:sub_FFF7A535
  FFF7815C  EF03              mov.l   sp, r3
  FFF7815E  6642              mov.l   #4, r2
  FFF78160  EF61              mov.l   r6, r1
  FFF78162  3938FC            bsr.w   sub_FFF77D9A  ; XREF OUT: 0xFFF77D9A:sub_FFF77D9A
  FFF78165  711600            add     #0, r1, r6
  FFF78168  2158              bne.b   loc_FFF781C0  ; XREF OUT: 0xFFF781C0:loc_FFF781C0
  FFF7816A  EC05              mov.l   8+var_8[sp], r5
  FFF7816C  6608              mov.l   #0, r8
  FFF7816E  ED5901            mov.l   4[r5], r9
  FFF78171  6615              mov.l   #1, r5
  FFF78173  ED9C0D            mov.l   34h[r9], r12
  FFF78176  59C646            movu.b  46h[r12], r6
  FFF78179  FD6265            shll    r6, r5
  FFF7817C  715AFF            add     #-1, r5, r10
  FFF7817F  2E5A              bra.b   loc_FFF781D9  ; XREF OUT: 0xFFF781D9:loc_FFF781D9
loc_FFF78181:
  ; XREF IN: 0xFFF781DB(Code_Near_Jump)
  FFF78181  EC05              mov.l   8+var_8[sp], r5
  FFF78183  EF91              mov.l   r9, r1
  FFF78185  A8D7              mov.l   8[r5], r7
  FFF78187  3960F2            bsr.w   sub_FFF773E7  ; XREF OUT: 0xFFF773E7:sub_FFF773E7
  FFF7818A  EDC504            mov.l   10h[r12], r5
  FFF7818D  EC04              mov.l   8+var_8[sp], r4
  FFF7818F  ED5F05            mov.l   14h[r5], r15
  FFF78192  B84D              movu.w  2[r4], r5
  FFF78194  76250020          and     #2000h, r5
  FFF78198  7EA5              push.l  r5
  FFF7819A  FF058D            sub     r8, r13, r5
  FFF7819D  7EA5              push.l  r5
  FFF7819F  FF437A            and     r7, r10, r3
  FFF781A2  FD6167            shar    r6, r7
  FFF781A5  EF72              mov.l   r7, r2
  FFF781A7  EFB4              mov.l   r11, r4
  FFF781A9  EF91              mov.l   r9, r1
  FFF781AB  7F1F              jsr     r15
  FFF781AD  6280              add     #8, sp
  FFF781AF  EF17              mov.l   r1, r7
  FFF781B1  EF91              mov.l   r9, r1
  FFF781B3  3968F2            bsr.w   sub_FFF7741B  ; XREF OUT: 0xFFF7741B:sub_FFF7741B
  FFF781B6  6107              cmp     #0, r7
  FFF781B8  2A15              bgt.b   loc_FFF781CD  ; XREF OUT: 0xFFF781CD:loc_FFF781CD
  FFF781BA  6107              cmp     #0, r7
  FFF781BC  2021              beq.b   loc_FFF781DD  ; XREF OUT: 0xFFF781DD:loc_FFF781DD
  FFF781BE  EF76              mov.l   r7, r6
loc_FFF781C0:
  ; XREF IN: 0xFFF78168(Code_Near_Jump)
  FFF781C0  A80D              mov.l   8+var_4[sp], r5
  FFF781C2  EC51              mov.l   [r5], r1
  FFF781C4  05872300          bsr.a   sub_FFF7A54B  ; XREF OUT: 0xFFF7A54B:sub_FFF7A54B
  FFF781C8  EF61              mov.l   r6, r1
  FFF781CA  3F6D0A            rtsd    #28h, r6-r13 ; '('
loc_FFF781CD:
  ; XREF IN: 0xFFF781B8(Code_Near_Jump)
  FFF781CD  EC04              mov.l   8+var_8[sp], r4
  FFF781CF  4B7B              add     r7, r11
  FFF781D1  A8C5              mov.l   8[r4], r5
  FFF781D3  4B78              add     r7, r8
  FFF781D5  4B75              add     r7, r5
  FFF781D7  A0C5              mov.l   r5, 8[r4]
loc_FFF781D9:
  ; XREF IN: 0xFFF7817F(Code_Near_Jump)
  FFF781D9  47D8              cmp     r13, r8
  FFF781DB  29A6              blt.b   loc_FFF78181  ; XREF OUT: 0xFFF78181:loc_FFF78181
loc_FFF781DD:
  ; XREF IN: 0xFFF781BC(Code_Near_Jump)
  FFF781DD  A80D              mov.l   8+var_4[sp], r5
  FFF781DF  EC51              mov.l   [r5], r1
  FFF781E1  056A2300          bsr.a   sub_FFF7A54B  ; XREF OUT: 0xFFF7A54B:sub_FFF7A54B
  FFF781E5  EF81              mov.l   r8, r1
  FFF781E7  3F6D0A            rtsd    #28h, r6-r13
