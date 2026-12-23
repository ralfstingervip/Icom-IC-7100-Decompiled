; ============================================================================
; Function: sub_FFF1811E
; Address:  0xFFF1811E - 0xFFF1825F (size=321 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF182C0 (sub_FFF182B7) [Code_Near_Call]
;   <- 0xFFF182CC (sub_FFF182B7) [Code_Near_Call]
;   <- 0xFFF28E82 (sub_FFF28C7C) [Code_Near_Call]
; Callees (4):
;   -> 0xFFF1AC14 (sub_FFF1AC14) [Code_Near_Call]
;   -> 0xFFF1754D (sub_FFF1754D) [Code_Near_Call]
;   -> 0xFFF7B5FB (sub_FFF7B5FB) [Code_Near_Call]
;   -> 0xFFF1825F (sub_FFF1825F) [Code_Near_Call]
; ============================================================================

sub_FFF1811E:
  ; XREF IN: 0xFFF182C0(Code_Near_Call), 0xFFF182CC(Code_Near_Call), 0xFFF28E82(Code_Near_Call)
  FFF1811E  6E6A              pushm   r6-r10
  FFF18120  6080              sub     #8, sp
  FFF18122  FB92D82C0000      mov.l   #byte_2CD8, r9  ; XREF OUT: 0x00002CD8:byte_2CD8
  FFF18128  599502            movu.b  2[r9], r5
  FFF1812B  6105              cmp     #0, r5
  FFF1812D  3ABE00            beq.w   loc_FFF181EB  ; XREF OUT: 0xFFF181EB:loc_FFF181EB
  FFF18130  FB4228DA0000      mov.l   #byte_DA28, r4  ; XREF OUT: 0x0000DA28:byte_DA28
  FFF18136  5845              movu.b  [r4], r5
  FFF18138  6105              cmp     #0, r5
  FFF1813A  3B2201            bne.w   loc_FFF1825C  ; XREF OUT: 0xFFF1825C:loc_FFF1825C
  FFF1813D  5D9802            movu.w  4[r9], r8
  FFF18140  FB4200A90000      mov.l   #byte_A900, r4  ; XREF OUT: 0x0000A900:byte_A900
  FFF18146  4B84              add     r8, r4
  FFF18148  FB7299A90000      mov.l   #byte_A999, r7  ; XREF OUT: 0x0000A999:byte_A999
  FFF1814E  E304              mov.l   r4, 8+var_8[sp]
  FFF18150  5D9403            movu.w  6[r9], r4
  FFF18153  4B87              add     r8, r7
  FFF18155  718320            add     #20h, r8, r3 ; ' '
  FFF18158  A00F              mov.l   r7, 8+var_4[sp]
  FFF1815A  D79302            mov.w   r3, 4[r9]
  FFF1815D  754320            mov.l   #20h, r3 ; ' '
  FFF18160  755420            cmp     #20h, r4 ; ' '
  FFF18163  2804              bge.b   loc_FFF18167  ; XREF OUT: 0xFFF18167:loc_FFF18167
  FFF18165  EF43              mov.l   r4, r3
loc_FFF18167:
  ; XREF IN: 0xFFF18163(Code_Near_Jump)
  FFF18167  5B33              movu.b  r3, r3
  FFF18169  4334              sub     r3, r4
  FFF1816B  FBA2FFA80000      mov.l   #byte_A8FF, r10  ; XREF OUT: 0x0000A8FF:byte_A8FF
  FFF18171  D79403            mov.w   r4, 6[r9]
  FFF18174  58A4              movu.b  [r10], r4
  FFF18176  FBF232AA0000      mov.l   #byte_AA32, r15  ; XREF OUT: 0x0000AA32:byte_AA32
  FFF1817C  44F4              cmp     [r15], r4
  FFF1817E  2113              bne.b   loc_FFF18191  ; XREF OUT: 0xFFF18191:loc_FFF18191
  FFF18180  EF02              mov.l   sp, r2
  FFF18182  710104            add     #8+var_4, sp, r1
  FFF18185  058F2A00          bsr.a   sub_FFF1AC14  ; XREF OUT: 0xFFF1AC14:sub_FFF1AC14
  FFF18189  EF13              mov.l   r1, r3
  FFF1818B  5B11              movu.b  r1, r1
  FFF1818D  6101              cmp     #0, r1
  FFF1818F  202A              beq.b   loc_FFF181B9  ; XREF OUT: 0xFFF181B9:loc_FFF181B9
loc_FFF18191:
  ; XREF IN: 0xFFF1817E(Code_Near_Jump)
  FFF18191  5B36              movu.b  r3, r6
  FFF18193  A80A              mov.l   8+var_4[sp], r2
  FFF18195  EC01              mov.l   8+var_8[sp], r1
  FFF18197  EF63              mov.l   r6, r3
  FFF18199  7F8F              smovf
  FFF1819B  6604              mov.l   #0, r4
  FFF1819D  58A5              movu.b  [r10], r5
  FFF1819F  734180DE01        add     #1DE80h, r4, r1
  FFF181A4  7615A000          mul     #0A0h, r5
  FFF181A8  A80A              mov.l   8+var_4[sp], r2
  FFF181AA  4B51              add     r5, r1
  FFF181AC  4B81              add     r8, r1
  FFF181AE  FF0572            sub     r7, r2, r5
  FFF181B1  4B51              add     r5, r1
  FFF181B3  EF63              mov.l   r6, r3
  FFF181B5  0598F3FF          bsr.a   sub_FFF1754D  ; XREF OUT: 0xFFF1754D:sub_FFF1754D
loc_FFF181B9:
  ; XREF IN: 0xFFF1818F(Code_Near_Jump)
  FFF181B9  5D9503            movu.w  6[r9], r5
  FFF181BC  6105              cmp     #0, r5
  FFF181BE  3B9E00            bne.w   loc_FFF1825C  ; XREF OUT: 0xFFF1825C:loc_FFF1825C
  FFF181C1  58A3              movu.b  [r10], r3
  FFF181C3  FBF232AA0000      mov.l   #byte_AA32, r15  ; XREF OUT: 0x0000AA32:byte_AA32
  FFF181C9  44F3              cmp     [r15], r3
  FFF181CB  2019              beq.b   loc_FFF181E4  ; XREF OUT: 0xFFF181E4:loc_FFF181E4
  FFF181CD  6601              mov.l   #0, r1
  FFF181CF  7311E0FB01        add     #1FBE0h, r1, r1
  FFF181D4  C3F3              mov.b   r3, [r15]
  FFF181D6  FB22FFA80000      mov.l   #byte_A8FF, r2  ; XREF OUT: 0x0000A8FF:byte_A8FF
  FFF181DC  6001              sub     #0, r1
  FFF181DE  6613              mov.l   #1, r3
  FFF181E0  056DF3FF          bsr.a   sub_FFF1754D  ; XREF OUT: 0xFFF1754D:sub_FFF1754D
loc_FFF181E4:
  ; XREF IN: 0xFFF181CB(Code_Near_Jump)
  FFF181E4  F9940200          mov.b   #0, 2[r9]
  FFF181E8  3F6A07            rtsd    #1Ch, r6-r10
loc_FFF181EB:
  ; XREF IN: 0xFFF1812D(Code_Near_Jump)
  FFF181EB  5895              movu.b  [r9], r5
  FFF181ED  6105              cmp     #0, r5
  FFF181EF  210F              bne.b   loc_FFF181FE  ; XREF OUT: 0xFFF181FE:loc_FFF181FE
  FFF181F1  FB422BDA0000      mov.l   #byte_DA2B, r4  ; XREF OUT: 0x0000DA2B:byte_DA2B
  FFF181F7  B1CD              movu.b  7[r4], r5
  FFF181F9  755519            cmp     #19h, r5
  FFF181FC  2960              blt.b   loc_FFF1825C  ; XREF OUT: 0xFFF1825C:loc_FFF1825C
loc_FFF181FE:
  ; XREF IN: 0xFFF181EF(Code_Near_Jump)
  FFF181FE  FB522BDA0000      mov.l   #byte_DA2B, r5  ; XREF OUT: 0x0000DA2B:byte_DA2B
  FFF18204  FB2299A90000      mov.l   #byte_A999, r2  ; XREF OUT: 0x0000A999:byte_A999
  FFF1820A  FB12BED30000      mov.l   #byte_D3BE, r1  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF18210  754397            mov.l   #-69h, r3
  FFF18213  3C5700            mov.b   #0, 7[r5]
  FFF18216  05E53306          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF1821A  6101              cmp     #0, r1
  FFF1821C  1A                bne.s   loc_FFF18226  ; XREF OUT: 0xFFF18226:loc_FFF18226
  FFF1821D  599501            movu.b  1[r9], r5
  FFF18220  6105              cmp     #0, r5
  FFF18222  2122              bne.b   loc_FFF18244  ; XREF OUT: 0xFFF18244:loc_FFF18244
  FFF18224  2E38              bra.b   loc_FFF1825C  ; XREF OUT: 0xFFF1825C:loc_FFF1825C
loc_FFF18226:
  ; XREF IN: 0xFFF1821C(Code_Near_Jump)
  FFF18226  FB1299A90000      mov.l   #byte_A999, r1  ; XREF OUT: 0x0000A999:byte_A999
  FFF1822C  FB22BED30000      mov.l   #byte_D3BE, r2  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF18232  754397            mov.l   #-69h, r3
  FFF18235  7F8F              smovf
  FFF18237  FB5261DA0000      mov.l   #byte_DA61, r5  ; XREF OUT: 0x0000DA61:byte_DA61
  FFF1823D  3C5100            mov.b   #0, 1[r5]
  FFF18240  F9940101          mov.b   #1, 1[r9]
loc_FFF18244:
  ; XREF IN: 0xFFF18222(Code_Near_Jump)
  FFF18244  5895              movu.b  [r9], r5
  FFF18246  6105              cmp     #0, r5
  FFF18248  210E              bne.b   loc_FFF18256  ; XREF OUT: 0xFFF18256:loc_FFF18256
  FFF1824A  FB4261DA0000      mov.l   #byte_DA61, r4  ; XREF OUT: 0x0000DA61:byte_DA61
  FFF18250  B04D              movu.b  1[r4], r5
  FFF18252  61D5              cmp     #0Dh, r5
  FFF18254  2308              bltu.b  loc_FFF1825C  ; XREF OUT: 0xFFF1825C:loc_FFF1825C
loc_FFF18256:
  ; XREF IN: 0xFFF18248(Code_Near_Jump)
  FFF18256  390900            bsr.w   sub_FFF1825F  ; XREF OUT: 0xFFF1825F:sub_FFF1825F
  FFF18259  3F6A07            rtsd    #1Ch, r6-r10
loc_FFF1825C:
  ; XREF IN: 0xFFF1813A(Code_Near_Jump), 0xFFF181BE(Code_Near_Jump), 0xFFF181FC(Code_Near_Jump), 0xFFF18224(Code_Near_Jump), 0xFFF18254(Code_Near_Jump)
  FFF1825C  3F6A07            rtsd    #1Ch, r6-r10
