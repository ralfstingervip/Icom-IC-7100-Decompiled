; ============================================================================
; Function: sub_FFF797BA
; Address:  0xFFF797BA - 0xFFF79885 (size=203 bytes, chunks=1)
; Callees (7):
;   -> 0xFFF77E01 (sub_FFF77E01) [Code_Near_Call]
;   -> 0xFFF7A535 (sub_FFF7A535) [Code_Near_Call]
;   -> 0xFFF78068 (sub_FFF78068) [Code_Near_Call]
;   -> 0xFFF77FA9 (sub_FFF77FA9) [Code_Near_Call]
;   -> 0xFFF7973E (sub_FFF7973E) [Code_Near_Call]
;   -> 0xFFF77CAA (sub_FFF77CAA) [Code_Near_Call]
;   -> 0xFFF7A54B (sub_FFF7A54B) [Code_Near_Call]
; ============================================================================

sub_FFF797BA:
  FFF797BA  6E6B              pushm   r6-r11
  FFF797BC  7100EC            add     #-14h, sp, sp
  FFF797BF  FB52EC2B0000      mov.l   #byte_2BEC, r5  ; XREF OUT: 0x00002BEC:byte_2BEC
  FFF797C5  EF48              mov.l   r4, r8
  FFF797C7  EF39              mov.l   r3, r9
  FFF797C9  EF2A              mov.l   r2, r10
  FFF797CB  EC5B              mov.l   [r5], r11
  FFF797CD  3934E6            bsr.w   sub_FFF77E01  ; XREF OUT: 0xFFF77E01:sub_FFF77E01
  FFF797D0  711700            add     #0, r1, r7
  FFF797D3  2805              bge.b   loc_FFF797D8  ; XREF OUT: 0xFFF797D8:loc_FFF797D8
  FFF797D5  38AB00            bra.w   loc_FFF79880  ; XREF OUT: 0xFFF79880:loc_FFF79880
loc_FFF797D8:
  ; XREF IN: 0xFFF797D3(Code_Near_Jump)
  FFF797D8  ECB1              mov.l   [r11], r1
  FFF797DA  055B0D00          bsr.a   sub_FFF7A535  ; XREF OUT: 0xFFF7A535:sub_FFF7A535
  FFF797DE  6601              mov.l   #0, r1
  FFF797E0  3988E8            bsr.w   sub_FFF78068  ; XREF OUT: 0xFFF78068:sub_FFF78068
  FFF797E3  EDB103            mov.l   0Ch[r11], r1
  FFF797E6  EF72              mov.l   r7, r2
  FFF797E8  39C1E7            bsr.w   sub_FFF77FA9  ; XREF OUT: 0xFFF77FA9:sub_FFF77FA9
  FFF797EB  711600            add     #0, r1, r6
  FFF797EE  18                bne.s   loc_FFF797F6  ; XREF OUT: 0xFFF797F6:loc_FFF797F6
  FFF797EF  FB7AFAB9          mov.l   #-4606h, r7
  FFF797F3  388300            bra.w   loc_FFF79876  ; XREF OUT: 0xFFF79876:loc_FFF79876
loc_FFF797F6:
  ; XREF IN: 0xFFF797EE(Code_Near_Jump)
  FFF797F6  A8E5              mov.l   8[r6], r5
  FFF797F8  EF04              mov.l   sp, r4
  FFF797FA  6215              add     #1, r5
  FFF797FC  A0E5              mov.l   r5, 8[r6]
  FFF797FE  A965              mov.l   10h[r6], r5
  FFF79800  710304            add     #14h+var_10, sp, r3
  FFF79803  ED5F0F            mov.l   3Ch[r5], r15
  FFF79806  EF71              mov.l   r7, r1
  FFF79808  EF62              mov.l   r6, r2
  FFF7980A  7F1F              jsr     r15
  FFF7980C  EF12              mov.l   r1, r2
  FFF7980E  7EA8              push.l  r8
  FFF79810  7EA9              push.l  r9
  FFF79812  A883              mov.l   1Ch+var_14[sp], r3
  FFF79814  71010C            add     #1Ch+var_10, sp, r1
  FFF79817  EFA4              mov.l   r10, r4
  FFF79819  3925FF            bsr.w   sub_FFF7973E  ; XREF OUT: 0xFFF7973E:sub_FFF7973E
  FFF7981C  6280              add     #8, sp
  FFF7981E  711700            add     #0, r1, r7
  FFF79821  2807              bge.b   loc_FFF79828  ; XREF OUT: 0xFFF79828:loc_FFF79828
  FFF79823  F16204            bset    #2, 4[r6].b
  FFF79826  2E4A              bra.b   loc_FFF79870  ; XREF OUT: 0xFFF79870:loc_FFF79870
loc_FFF79828:
  ; XREF IN: 0xFFF79821(Code_Near_Jump)
  FFF79828  06C5673A          cmp     74h[r6].uw, r7
  FFF7982C  2124              bne.b   loc_FFF79850  ; XREF OUT: 0xFFF79850:loc_FFF79850
  FFF7982E  716164            add     #64h, r6, r1 ; 'd'
  FFF79831  710204            add     #14h+var_10, sp, r2
  FFF79834  EF73              mov.l   r7, r3
  FFF79836  6107              cmp     #0, r7
  FFF79838  1D                bne.s   loc_FFF7983D  ; XREF OUT: 0xFFF7983D:loc_FFF7983D
  FFF79839  6604              mov.l   #0, r4
  FFF7983B  2E0C              bra.b   loc_FFF79847  ; XREF OUT: 0xFFF79847:loc_FFF79847
loc_FFF7983D:
  ; XREF IN: 0xFFF79838(Code_Near_Jump)
  FFF7983D  7F83              scmpu
  FFF7983F  FCDB42            scgeu.l r4
  FFF79842  FCDB55            scleu.l r5
  FFF79845  4354              sub     r5, r4
loc_FFF79847:
  ; XREF IN: 0xFFF7983B(Code_Near_Jump)
  FFF79847  6104              cmp     #0, r4
  FFF79849  1F                bne.s   loc_FFF79850  ; XREF OUT: 0xFFF79850:loc_FFF79850
  FFF7984A  AE65              mov.l   60h[r6], r5
  FFF7984C  068405            cmp     [sp].l, r5
  FFF7984F  12                beq.s   loc_FFF79859  ; XREF OUT: 0xFFF79859:loc_FFF79859
loc_FFF79850:
  ; XREF IN: 0xFFF7982C(Code_Near_Jump), 0xFFF79849(Code_Near_Jump)
  FFF79850  F16204            bset    #2, 4[r6].b
  FFF79853  FB7AFBB9          mov.l   #-4605h, r7
  FFF79857  2E19              bra.b   loc_FFF79870  ; XREF OUT: 0xFFF79870:loc_FFF79870
loc_FFF79859:
  ; XREF IN: 0xFFF7984F(Code_Near_Jump)
  FFF79859  F16A04            bclr    #2, 4[r6].b
  FFF7985C  EC62              mov.l   [r6], r2
  FFF7985E  71B124            add     #24h, r11, r1 ; '$'
  FFF79861  6613              mov.l   #1, r3
  FFF79863  3947E4            bsr.w   sub_FFF77CAA  ; XREF OUT: 0xFFF77CAA:sub_FFF77CAA
  FFF79866  EC62              mov.l   [r6], r2
  FFF79868  71B11C            add     #1Ch, r11, r1
  FFF7986B  6613              mov.l   #1, r3
  FFF7986D  393DE4            bsr.w   sub_FFF77CAA  ; XREF OUT: 0xFFF77CAA:sub_FFF77CAA
loc_FFF79870:
  ; XREF IN: 0xFFF79826(Code_Near_Jump), 0xFFF79857(Code_Near_Jump)
  FFF79870  A8E5              mov.l   8[r6], r5
  FFF79872  6015              sub     #1, r5
  FFF79874  A0E5              mov.l   r5, 8[r6]
loc_FFF79876:
  ; XREF IN: 0xFFF797F3(Code_Near_Jump)
  FFF79876  ECB1              mov.l   [r11], r1
  FFF79878  FD745700          min     #0, r7
  FFF7987C  05CF0C00          bsr.a   sub_FFF7A54B  ; XREF OUT: 0xFFF7A54B:sub_FFF7A54B
loc_FFF79880:
  ; XREF IN: 0xFFF797D5(Code_Near_Jump)
  FFF79880  EF71              mov.l   r7, r1
  FFF79882  3F6B0B            rtsd    #2Ch, r6-r11
