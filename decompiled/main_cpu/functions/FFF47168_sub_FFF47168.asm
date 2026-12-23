; ============================================================================
; Function: sub_FFF47168
; Address:  0xFFF47168 - 0xFFF473DE (size=630 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF4714B (sub_FFF47120) [Code_Near_Jump]
; Callees (3):
;   -> 0xFFF470A6 (sub_FFF470A6) [Code_Near_Call]
;   -> 0xFFF4F491 (sub_FFF4F491) [Code_Near_Call]
;   -> 0xFFF54E36 (sub_FFF54E36) [Code_Near_Call]
; ============================================================================

sub_FFF47168:
  ; XREF IN: 0xFFF4714B(Code_Near_Jump)
  FFF47168  6E67              pushm   r6-r7
  FFF4716A  FB5200DD0000      mov.l   #byte_DD00, r5  ; XREF OUT: 0x0000DD00:byte_DD00
  FFF47170  5851              movu.b  [r5], r1
  FFF47172  FB72CE3F0000      mov.l   #byte_3FCE, r7  ; XREF OUT: 0x00003FCE:byte_3FCE
  FFF47178  392EFF            bsr.w   sub_FFF470A6  ; XREF OUT: 0xFFF470A6:sub_FFF470A6
  FFF4717B  5C75              movu.w  [r7], r5
  FFF4717D  EF16              mov.l   r1, r6
  FFF4717F  6105              cmp     #0, r5
  FFF47181  3B4601            bne.w   loc_FFF472C7  ; XREF OUT: 0xFFF472C7:loc_FFF472C7
  FFF47184  050D8300          bsr.a   sub_FFF4F491  ; XREF OUT: 0xFFF4F491:sub_FFF4F491
  FFF47188  6101              cmp     #0, r1
  FFF4718A  3B0F01            bne.w   loc_FFF47299  ; XREF OUT: 0xFFF47299:loc_FFF47299
  FFF4718D  FB52D2380000      mov.l   #byte_38D2, r5  ; XREF OUT: 0x000038D2:byte_38D2
  FFF47193  5854              movu.b  [r5], r4
  FFF47195  FD74C41E          tst     #1Eh, r4
  FFF47199  3B2E01            bne.w   loc_FFF472C7  ; XREF OUT: 0xFFF472C7:loc_FFF472C7
  FFF4719C  F450              btst    #0, [r5].b
  FFF4719E  3B2901            bne.w   loc_FFF472C7  ; XREF OUT: 0xFFF472C7:loc_FFF472C7
  FFF471A1  F457              btst    #7, [r5].b
  FFF471A3  3B2401            bne.w   loc_FFF472C7  ; XREF OUT: 0xFFF472C7:loc_FFF472C7
  FFF471A6  FB32A4E10000      mov.l   #byte_E1A4, r3  ; XREF OUT: 0x0000E1A4:byte_E1A4
  FFF471AC  5834              movu.b  [r3], r4
  FFF471AE  6104              cmp     #0, r4
  FFF471B0  12                beq.s   loc_FFF471BA  ; XREF OUT: 0xFFF471BA:loc_FFF471BA
  FFF471B1  B05C              movu.b  1[r5], r4
  FFF471B3  F83400            mov.b   #0, [r3]
  FFF471B6  6434              and     #3, r4
  FFF471B8  805C              mov.b   r4, 1[r5]
loc_FFF471BA:
  ; XREF IN: 0xFFF471B0(Code_Near_Jump)
  FFF471BA  B05C              movu.b  1[r5], r4
  FFF471BC  FD78C4FC00        tst     #0FCh, r4
  FFF471C1  3B0601            bne.w   loc_FFF472C7  ; XREF OUT: 0xFFF472C7:loc_FFF472C7
  FFF471C4  FB1230DD0000      mov.l   #byte_DD30, r1  ; XREF OUT: 0x0000DD30:byte_DD30
  FFF471CA  5814              movu.b  [r1], r4
  FFF471CC  6104              cmp     #0, r4
  FFF471CE  200E              beq.b   loc_FFF471DC  ; XREF OUT: 0xFFF471DC:loc_FFF471DC
  FFF471D0  FB1237DD0000      mov.l   #byte_DD37, r1  ; XREF OUT: 0x0000DD37:byte_DD37
  FFF471D6  F81400            mov.b   #0, [r1]
  FFF471D9  F15201            bset    #2, 1[r5].b
loc_FFF471DC:
  ; XREF IN: 0xFFF471CE(Code_Near_Jump)
  FFF471DC  6126              cmp     #2, r6
  FFF471DE  231A              bltu.b  loc_FFF471F8  ; XREF OUT: 0xFFF471F8:loc_FFF471F8
  FFF471E0  FB1231DD0000      mov.l   #byte_DD31, r1  ; XREF OUT: 0x0000DD31:byte_DD31
  FFF471E6  5814              movu.b  [r1], r4
  FFF471E8  6104              cmp     #0, r4
  FFF471EA  200E              beq.b   loc_FFF471F8  ; XREF OUT: 0xFFF471F8:loc_FFF471F8
  FFF471EC  FB1238DD0000      mov.l   #byte_DD38, r1  ; XREF OUT: 0x0000DD38:byte_DD38
  FFF471F2  F81400            mov.b   #0, [r1]
  FFF471F5  F15301            bset    #3, 1[r5].b
loc_FFF471F8:
  ; XREF IN: 0xFFF471DE(Code_Near_Jump), 0xFFF471EA(Code_Near_Jump)
  FFF471F8  6136              cmp     #3, r6
  FFF471FA  231A              bltu.b  loc_FFF47214  ; XREF OUT: 0xFFF47214:loc_FFF47214
  FFF471FC  FB1232DD0000      mov.l   #byte_DD32, r1  ; XREF OUT: 0x0000DD32:byte_DD32
  FFF47202  5814              movu.b  [r1], r4
  FFF47204  6104              cmp     #0, r4
  FFF47206  200E              beq.b   loc_FFF47214  ; XREF OUT: 0xFFF47214:loc_FFF47214
  FFF47208  FB1239DD0000      mov.l   #byte_DD39, r1  ; XREF OUT: 0x0000DD39:byte_DD39
  FFF4720E  F81400            mov.b   #0, [r1]
  FFF47211  F15401            bset    #4, 1[r5].b
loc_FFF47214:
  ; XREF IN: 0xFFF471FA(Code_Near_Jump), 0xFFF47206(Code_Near_Jump)
  FFF47214  FB220BE20000      mov.l   #byte_E20B, r2  ; XREF OUT: 0x0000E20B:byte_E20B
  FFF4721A  5824              movu.b  [r2], r4
  FFF4721C  6104              cmp     #0, r4
  FFF4721E  2124              bne.b   loc_FFF47242  ; XREF OUT: 0xFFF47242:loc_FFF47242
  FFF47220  F454              btst    #4, [r5].b
  FFF47222  2168              bne.b   loc_FFF4728A  ; XREF OUT: 0xFFF4728A:loc_FFF4728A
  FFF47224  6146              cmp     #4, r6
  FFF47226  2364              bltu.b  loc_FFF4728A  ; XREF OUT: 0xFFF4728A:loc_FFF4728A
  FFF47228  FB2233DD0000      mov.l   #byte_DD33, r2  ; XREF OUT: 0x0000DD33:byte_DD33
  FFF4722E  5824              movu.b  [r2], r4
  FFF47230  6104              cmp     #0, r4
  FFF47232  2058              beq.b   loc_FFF4728A  ; XREF OUT: 0xFFF4728A:loc_FFF4728A
  FFF47234  FB223ADD0000      mov.l   #byte_DD3A, r2  ; XREF OUT: 0x0000DD3A:byte_DD3A
  FFF4723A  F82400            mov.b   #0, [r2]
  FFF4723D  F15501            bset    #5, 1[r5].b
  FFF47240  2E4A              bra.b   loc_FFF4728A  ; XREF OUT: 0xFFF4728A:loc_FFF4728A
loc_FFF47242:
  ; XREF IN: 0xFFF4721E(Code_Near_Jump)
  FFF47242  FB2233DD0000      mov.l   #byte_DD33, r2  ; XREF OUT: 0x0000DD33:byte_DD33
  FFF47248  5824              movu.b  [r2], r4
  FFF4724A  6104              cmp     #0, r4
  FFF4724C  200E              beq.b   loc_FFF4725A  ; XREF OUT: 0xFFF4725A:loc_FFF4725A
  FFF4724E  FB223ADD0000      mov.l   #byte_DD3A, r2  ; XREF OUT: 0x0000DD3A:byte_DD3A
  FFF47254  F82400            mov.b   #0, [r2]
  FFF47257  F15501            bset    #5, 1[r5].b
loc_FFF4725A:
  ; XREF IN: 0xFFF4724C(Code_Near_Jump)
  FFF4725A  FB2234DD0000      mov.l   #byte_DD34, r2  ; XREF OUT: 0x0000DD34:byte_DD34
  FFF47260  5824              movu.b  [r2], r4
  FFF47262  6104              cmp     #0, r4
  FFF47264  200E              beq.b   loc_FFF47272  ; XREF OUT: 0xFFF47272:loc_FFF47272
  FFF47266  FB223BDD0000      mov.l   #byte_DD3B, r2  ; XREF OUT: 0x0000DD3B:byte_DD3B
  FFF4726C  F82400            mov.b   #0, [r2]
  FFF4726F  F15601            bset    #6, 1[r5].b
loc_FFF47272:
  ; XREF IN: 0xFFF47264(Code_Near_Jump)
  FFF47272  FB2235DD0000      mov.l   #byte_DD35, r2  ; XREF OUT: 0x0000DD35:byte_DD35
  FFF47278  5824              movu.b  [r2], r4
  FFF4727A  6104              cmp     #0, r4
  FFF4727C  200E              beq.b   loc_FFF4728A  ; XREF OUT: 0xFFF4728A:loc_FFF4728A
  FFF4727E  FB223CDD0000      mov.l   #byte_DD3C, r2  ; XREF OUT: 0x0000DD3C:byte_DD3C
  FFF47284  F82400            mov.b   #0, [r2]
  FFF47287  F15701            bset    #7, 1[r5].b
loc_FFF4728A:
  ; XREF IN: 0xFFF47222(Code_Near_Jump), 0xFFF47226(Code_Near_Jump), 0xFFF47232(Code_Near_Jump), 0xFFF47240(Code_Near_Jump), 0xFFF4727C(Code_Near_Jump)
  FFF4728A  FB422EDD0000      mov.l   #byte_DD2E, r4  ; XREF OUT: 0x0000DD2E:byte_DD2E
  FFF47290  F84401            mov.b   #1, [r4]
  FFF47293  F879D007          mov.w   #7D0h, [r7]
  FFF47297  2E30              bra.b   loc_FFF472C7  ; XREF OUT: 0xFFF472C7:loc_FFF472C7
loc_FFF47299:
  ; XREF IN: 0xFFF4718A(Code_Near_Jump)
  FFF47299  FB32A4E10000      mov.l   #byte_E1A4, r3  ; XREF OUT: 0x0000E1A4:byte_E1A4
  FFF4729F  FB4238E40000      mov.l   #byte_E438, r4  ; XREF OUT: 0x0000E438:byte_E438
  FFF472A5  F83400            mov.b   #0, [r3]
  FFF472A8  F447              btst    #7, [r4].b
  FFF472AA  211D              bne.b   loc_FFF472C7  ; XREF OUT: 0xFFF472C7:loc_FFF472C7
  FFF472AC  FB32C2390000      mov.l   #byte_39C2, r3  ; XREF OUT: 0x000039C2:byte_39C2
  FFF472B2  5C35              movu.w  [r3], r5
  FFF472B4  6105              cmp     #0, r5
  FFF472B6  2011              beq.b   loc_FFF472C7  ; XREF OUT: 0xFFF472C7:loc_FFF472C7
  FFF472B8  FB32C4390000      mov.l   #byte_39C4, r3  ; XREF OUT: 0x000039C4:byte_39C4
  FFF472BE  F83500            mov.w   #0, [r3]
  FFF472C1  F046              bset    #6, [r4].b
  FFF472C3  F879D007          mov.w   #7D0h, [r7]
loc_FFF472C7:
  ; XREF IN: 0xFFF47181(Code_Near_Jump), 0xFFF47199(Code_Near_Jump), 0xFFF4719E(Code_Near_Jump), 0xFFF471A3(Code_Near_Jump), 0xFFF471C1(Code_Near_Jump), 0xFFF47297(Code_Near_Jump), 0xFFF472AA(Code_Near_Jump), 0xFFF472B6(Code_Near_Jump)
  FFF472C7  056FDB00          bsr.a   sub_FFF54E36  ; XREF OUT: 0xFFF54E36:sub_FFF54E36
  FFF472CB  6101              cmp     #0, r1
  FFF472CD  3B0E01            bne.w   loc_FFF473DB  ; XREF OUT: 0xFFF473DB:loc_FFF473DB
  FFF472D0  FB42A2E10000      mov.l   #byte_E1A2, r4  ; XREF OUT: 0x0000E1A2:byte_E1A2
  FFF472D6  F444              btst    #4, [r4].b
  FFF472D8  202F              beq.b   loc_FFF47307  ; XREF OUT: 0xFFF47307:loc_FFF47307
  FFF472DA  FB52CEE90000      mov.l   #byte_E9CE, r5  ; XREF OUT: 0x0000E9CE:byte_E9CE
  FFF472E0  5855              movu.b  [r5], r5
  FFF472E2  6105              cmp     #0, r5
  FFF472E4  2123              bne.b   loc_FFF47307  ; XREF OUT: 0xFFF47307:loc_FFF47307
  FFF472E6  FB52D2380000      mov.l   #byte_38D2, r5  ; XREF OUT: 0x000038D2:byte_38D2
  FFF472EC  F451              btst    #1, [r5].b
  FFF472EE  2119              bne.b   loc_FFF47307  ; XREF OUT: 0xFFF47307:loc_FFF47307
  FFF472F0  6602              mov.l   #0, r2
  FFF472F2  FB1237DD0000      mov.l   #byte_DD37, r1  ; XREF OUT: 0x0000DD37:byte_DD37
  FFF472F8  C312              mov.b   r2, [r1]
  FFF472FA  FB1230DD0000      mov.l   #byte_DD30, r1  ; XREF OUT: 0x0000DD30:byte_DD30
  FFF47300  C312              mov.b   r2, [r1]
  FFF47302  F15A01            bclr    #2, 1[r5].b
  FFF47305  F04C              bclr    #4, [r4].b
loc_FFF47307:
  ; XREF IN: 0xFFF472D8(Code_Near_Jump), 0xFFF472E4(Code_Near_Jump), 0xFFF472EE(Code_Near_Jump)
  FFF47307  F445              btst    #5, [r4].b
  FFF47309  2033              beq.b   loc_FFF4733C  ; XREF OUT: 0xFFF4733C:loc_FFF4733C
  FFF4730B  FB52CFE90000      mov.l   #byte_E9CF, r5  ; XREF OUT: 0x0000E9CF:byte_E9CF
  FFF47311  5855              movu.b  [r5], r5
  FFF47313  6105              cmp     #0, r5
  FFF47315  2127              bne.b   loc_FFF4733C  ; XREF OUT: 0xFFF4733C:loc_FFF4733C
  FFF47317  6126              cmp     #2, r6
  FFF47319  2323              bltu.b  loc_FFF4733C  ; XREF OUT: 0xFFF4733C:loc_FFF4733C
  FFF4731B  FB52D2380000      mov.l   #byte_38D2, r5  ; XREF OUT: 0x000038D2:byte_38D2
  FFF47321  F452              btst    #2, [r5].b
  FFF47323  2119              bne.b   loc_FFF4733C  ; XREF OUT: 0xFFF4733C:loc_FFF4733C
  FFF47325  6602              mov.l   #0, r2
  FFF47327  FB1238DD0000      mov.l   #byte_DD38, r1  ; XREF OUT: 0x0000DD38:byte_DD38
  FFF4732D  C312              mov.b   r2, [r1]
  FFF4732F  FB1231DD0000      mov.l   #byte_DD31, r1  ; XREF OUT: 0x0000DD31:byte_DD31
  FFF47335  C312              mov.b   r2, [r1]
  FFF47337  F15B01            bclr    #3, 1[r5].b
  FFF4733A  F04D              bclr    #5, [r4].b
loc_FFF4733C:
  ; XREF IN: 0xFFF47309(Code_Near_Jump), 0xFFF47315(Code_Near_Jump), 0xFFF47319(Code_Near_Jump), 0xFFF47323(Code_Near_Jump)
  FFF4733C  F446              btst    #6, [r4].b
  FFF4733E  2033              beq.b   loc_FFF47371  ; XREF OUT: 0xFFF47371:loc_FFF47371
  FFF47340  FB52D0E90000      mov.l   #byte_E9D0, r5  ; XREF OUT: 0x0000E9D0:byte_E9D0
  FFF47346  5855              movu.b  [r5], r5
  FFF47348  6105              cmp     #0, r5
  FFF4734A  2127              bne.b   loc_FFF47371  ; XREF OUT: 0xFFF47371:loc_FFF47371
  FFF4734C  6136              cmp     #3, r6
  FFF4734E  2323              bltu.b  loc_FFF47371  ; XREF OUT: 0xFFF47371:loc_FFF47371
  FFF47350  FB52D2380000      mov.l   #byte_38D2, r5  ; XREF OUT: 0x000038D2:byte_38D2
  FFF47356  F453              btst    #3, [r5].b
  FFF47358  2119              bne.b   loc_FFF47371  ; XREF OUT: 0xFFF47371:loc_FFF47371
  FFF4735A  6602              mov.l   #0, r2
  FFF4735C  FB1239DD0000      mov.l   #byte_DD39, r1  ; XREF OUT: 0x0000DD39:byte_DD39
  FFF47362  C312              mov.b   r2, [r1]
  FFF47364  FB1232DD0000      mov.l   #byte_DD32, r1  ; XREF OUT: 0x0000DD32:byte_DD32
  FFF4736A  C312              mov.b   r2, [r1]
  FFF4736C  F15C01            bclr    #4, 1[r5].b
  FFF4736F  F04E              bclr    #6, [r4].b
loc_FFF47371:
  ; XREF IN: 0xFFF4733E(Code_Near_Jump), 0xFFF4734A(Code_Near_Jump), 0xFFF4734E(Code_Near_Jump), 0xFFF47358(Code_Near_Jump)
  FFF47371  F447              btst    #7, [r4].b
  FFF47373  2068              beq.b   loc_FFF473DB  ; XREF OUT: 0xFFF473DB:loc_FFF473DB
  FFF47375  FB52D1E90000      mov.l   #byte_E9D1, r5  ; XREF OUT: 0x0000E9D1:byte_E9D1
  FFF4737B  5855              movu.b  [r5], r5
  FFF4737D  6105              cmp     #0, r5
  FFF4737F  215C              bne.b   loc_FFF473DB  ; XREF OUT: 0xFFF473DB:loc_FFF473DB
  FFF47381  6146              cmp     #4, r6
  FFF47383  220E              bgeu.b  loc_FFF47391  ; XREF OUT: 0xFFF47391:loc_FFF47391
  FFF47385  FB220BE20000      mov.l   #byte_E20B, r2  ; XREF OUT: 0x0000E20B:byte_E20B
  FFF4738B  5825              movu.b  [r2], r5
  FFF4738D  6105              cmp     #0, r5
  FFF4738F  204C              beq.b   loc_FFF473DB  ; XREF OUT: 0xFFF473DB:loc_FFF473DB
loc_FFF47391:
  ; XREF IN: 0xFFF47383(Code_Near_Jump)
  FFF47391  FB52D2380000      mov.l   #byte_38D2, r5  ; XREF OUT: 0x000038D2:byte_38D2
  FFF47397  F454              btst    #4, [r5].b
  FFF47399  2142              bne.b   loc_FFF473DB  ; XREF OUT: 0xFFF473DB:loc_FFF473DB
  FFF4739B  6603              mov.l   #0, r3
  FFF4739D  FB223ADD0000      mov.l   #byte_DD3A, r2  ; XREF OUT: 0x0000DD3A:byte_DD3A
  FFF473A3  C323              mov.b   r3, [r2]
  FFF473A5  FB2233DD0000      mov.l   #byte_DD33, r2  ; XREF OUT: 0x0000DD33:byte_DD33
  FFF473AB  F15D01            bclr    #5, 1[r5].b
  FFF473AE  C323              mov.b   r3, [r2]
  FFF473B0  FB223BDD0000      mov.l   #byte_DD3B, r2  ; XREF OUT: 0x0000DD3B:byte_DD3B
  FFF473B6  C323              mov.b   r3, [r2]
  FFF473B8  FB2234DD0000      mov.l   #byte_DD34, r2  ; XREF OUT: 0x0000DD34:byte_DD34
  FFF473BE  C323              mov.b   r3, [r2]
  FFF473C0  F15E01            bclr    #6, 1[r5].b
  FFF473C3  FB223CDD0000      mov.l   #byte_DD3C, r2  ; XREF OUT: 0x0000DD3C:byte_DD3C
  FFF473C9  C323              mov.b   r3, [r2]
  FFF473CB  FB2235DD0000      mov.l   #byte_DD35, r2  ; XREF OUT: 0x0000DD35:byte_DD35
  FFF473D1  C323              mov.b   r3, [r2]
  FFF473D3  F15F01            bclr    #7, 1[r5].b
  FFF473D6  F04F              bclr    #7, [r4].b
  FFF473D8  3F6702            rtsd    #8, r6-r7
loc_FFF473DB:
  ; XREF IN: 0xFFF472CD(Code_Near_Jump), 0xFFF47373(Code_Near_Jump), 0xFFF4737F(Code_Near_Jump), 0xFFF4738F(Code_Near_Jump), 0xFFF47399(Code_Near_Jump)
  FFF473DB  3F6702            rtsd    #8, r6-r7
