; ============================================================================
; Function: sub_FFF4A7D6
; Address:  0xFFF4A7D6 - 0xFFF4A8A1 (size=203 bytes, chunks=1)
; Callers (4):
;   <- 0xFFF47D68 (sub_FFF47C26) [Code_Near_Call]
;   <- 0xFFF47DEA (sub_FFF47C26) [Code_Near_Call]
;   <- 0xFFF48E72 (sub_FFF48E5B) [Code_Near_Call]
;   <- 0xFFF48F94 (sub_FFF48F53) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF48627 (sub_FFF48627) [Code_Near_Call]
;   -> 0xFFF483D9 (sub_FFF483D9) [Code_Near_Call]
; ============================================================================

sub_FFF4A7D6:
  ; XREF IN: 0xFFF47D68(Code_Near_Call), 0xFFF47DEA(Code_Near_Call), 0xFFF48E72(Code_Near_Call), 0xFFF48F94(Code_Near_Call)
  FFF4A7D6  6E6C              pushm   r6-r12
  FFF4A7D8  6040              sub     #4, sp
  FFF4A7DA  EF2A              mov.l   r2, r10
  FFF4A7DC  EF1B              mov.l   r1, r11
  FFF4A7DE  EF36              mov.l   r3, r6
  FFF4A7E0  EF21              mov.l   r2, r1
  FFF4A7E2  5B32              movu.b  r3, r2
  FFF4A7E4  3943DE            bsr.w   sub_FFF48627  ; XREF OUT: 0xFFF48627:sub_FFF48627
  FFF4A7E7  6216              add     #1, r6
  FFF4A7E9  FBCEFFFF00        mov.l   #byte_FFFF, r12  ; XREF OUT: 0x0000FFFF:byte_FFFF
  FFF4A7EE  EF18              mov.l   r1, r8
  FFF4A7F0  EFA1              mov.l   r10, r1
  FFF4A7F2  5B62              movu.b  r6, r2
  FFF4A7F4  EFC9              mov.l   r12, r9
  FFF4A7F6  3931DE            bsr.w   sub_FFF48627  ; XREF OUT: 0xFFF48627:sub_FFF48627
  FFF4A7F9  7558FF            cmp     #-1, r8
  FFF4A7FC  3A9800            beq.w   loc_FFF4A894  ; XREF OUT: 0xFFF4A894:loc_FFF4A894
  FFF4A7FF  7551FF            cmp     #-1, r1
  FFF4A802  3A9200            beq.w   loc_FFF4A894  ; XREF OUT: 0xFFF4A894:loc_FFF4A894
  FFF4A805  6218              add     #1, r8
  FFF4A807  5B87              movu.b  r8, r7
  FFF4A809  4717              cmp     r1, r7
  FFF4A80B  3A9300            beq.w   loc_FFF4A89E  ; XREF OUT: 0xFFF4A89E:loc_FFF4A89E
  FFF4A80E  6011              sub     #1, r1
  FFF4A810  5B16              movu.b  r1, r6
  FFF4A812  FF0276            sub     r7, r6, r2
  FFF4A815  6212              add     #1, r2
  FFF4A817  FF21A7            add     r10, r7, r1
  FFF4A81A  6613              mov.l   #1, r3
  FFF4A81C  5B22              movu.b  r2, r2
  FFF4A81E  39BBDB            bsr.w   sub_FFF483D9  ; XREF OUT: 0xFFF483D9:sub_FFF483D9
  FFF4A821  6101              cmp     #0, r1
  FFF4A823  2171              bne.b   loc_FFF4A894  ; XREF OUT: 0xFFF4A894:loc_FFF4A894
  FFF4A825  663F              mov.l   #3, r15
  FFF4A827  EF73              mov.l   r7, r3
  FFF4A829  0A                bra.s   loc_FFF4A833  ; XREF OUT: 0xFFF4A833:loc_FFF4A833
loc_FFF4A82A:
  ; XREF IN: 0xFFF4A837(Code_Near_Jump)
  FFF4A82A  FEC3A5            movu.b  [r3, r10], r5
  FFF4A82D  755530            cmp     #30h, r5 ; '0'
  FFF4A830  19                bne.s   loc_FFF4A839  ; XREF OUT: 0xFFF4A839:loc_FFF4A839
  FFF4A831  6213              add     #1, r3
loc_FFF4A833:
  ; XREF IN: 0xFFF4A829(Code_Near_Jump)
  FFF4A833  5B33              movu.b  r3, r3
  FFF4A835  4763              cmp     r6, r3
  FFF4A837  29F3              blt.b   loc_FFF4A82A  ; XREF OUT: 0xFFF4A82A:loc_FFF4A82A
loc_FFF4A839:
  ; XREF IN: 0xFFF4A830(Code_Near_Jump)
  FFF4A839  EF37              mov.l   r3, r7
  FFF4A83B  2E0D              bra.b   loc_FFF4A848  ; XREF OUT: 0xFFF4A848:loc_FFF4A848
loc_FFF4A83D:
  ; XREF IN: 0xFFF4A84A(Code_Near_Jump)
  FFF4A83D  FEC3A5            movu.b  [r3, r10], r5
  FFF4A840  75552E            cmp     #2Eh, r5 ; '.'
  FFF4A843  11                beq.s   loc_FFF4A84C  ; XREF OUT: 0xFFF4A84C:loc_FFF4A84C
  FFF4A844  6213              add     #1, r3
  FFF4A846  5B33              movu.b  r3, r3
loc_FFF4A848:
  ; XREF IN: 0xFFF4A83B(Code_Near_Jump)
  FFF4A848  4763              cmp     r6, r3
  FFF4A84A  2BF3              ble.b   loc_FFF4A83D  ; XREF OUT: 0xFFF4A83D:loc_FFF4A83D
loc_FFF4A84C:
  ; XREF IN: 0xFFF4A843(Code_Near_Jump)
  FFF4A84C  FF0473            sub     r7, r3, r4
  FFF4A84F  6134              cmp     #3, r4
  FFF4A851  2A43              bgt.b   loc_FFF4A894  ; XREF OUT: 0xFFF4A894:loc_FFF4A894
loc_FFF4A853:
  ; XREF IN: 0xFFF4A869(Code_Near_Jump)
  FFF4A853  6013              sub     #1, r3
  FFF4A855  5B33              movu.b  r3, r3
  FFF4A857  2E17              bra.b   loc_FFF4A86E  ; XREF OUT: 0xFFF4A86E:loc_FFF4A86E
loc_FFF4A859:
  ; XREF IN: 0xFFF4A870(Code_Near_Jump)
  FFF4A859  601F              sub     #1, r15
  FFF4A85B  5BFF              movu.b  r15, r15
  FFF4A85D  FF240F            add     sp, r15, r4
  FFF4A860  4773              cmp     r7, r3
  FFF4A862  2909              blt.b   loc_FFF4A86B  ; XREF OUT: 0xFFF4A86B:loc_FFF4A86B
  FFF4A864  FEC3A5            movu.b  [r3, r10], r5
  FFF4A867  C345              mov.b   r5, [r4]
  FFF4A869  2EEA              bra.b   loc_FFF4A853  ; XREF OUT: 0xFFF4A853:loc_FFF4A853
loc_FFF4A86B:
  ; XREF IN: 0xFFF4A862(Code_Near_Jump)
  FFF4A86B  F84430            mov.b   #30h, [r4] ; '0'
loc_FFF4A86E:
  ; XREF IN: 0xFFF4A857(Code_Near_Jump)
  FFF4A86E  610F              cmp     #0, r15
  FFF4A870  24E9              bgtu.b  loc_FFF4A859  ; XREF OUT: 0xFFF4A859:loc_FFF4A859
  FFF4A872  B00D              movu.b  4+var_3[sp], r5
  FFF4A874  B083              movu.b  4+var_2[sp], r3
  FFF4A876  7154D0            add     #-30h, r5, r4
  FFF4A879  5805              movu.b  4+var_4[sp], r5
  FFF4A87B  7133D0            add     #-30h, r3, r3
  FFF4A87E  63A4              mul     #0Ah, r4
  FFF4A880  4B43              add     r4, r3
  FFF4A882  7154D0            add     #-30h, r5, r4
  FFF4A885  751464            mul     #64h, r4 ; 'd'
  FFF4A888  4B43              add     r4, r3
  FFF4A88A  5F39              movu.w  r3, r9
  FFF4A88C  76096801          cmp     #168h, r9
  FFF4A890  2B04              ble.b   loc_FFF4A894  ; XREF OUT: 0xFFF4A894:loc_FFF4A894
  FFF4A892  EFC9              mov.l   r12, r9
loc_FFF4A894:
  ; XREF IN: 0xFFF4A7FC(Code_Near_Jump), 0xFFF4A802(Code_Near_Jump), 0xFFF4A823(Code_Near_Jump), 0xFFF4A851(Code_Near_Jump), 0xFFF4A890(Code_Near_Jump)
  FFF4A894  5F99              movu.w  r9, r9
  FFF4A896  7709FFFF00        cmp     #0FFFFh, r9
  FFF4A89B  13                beq.s   loc_FFF4A89E  ; XREF OUT: 0xFFF4A89E:loc_FFF4A89E
  FFF4A89C  D3B9              mov.w   r9, [r11]
loc_FFF4A89E:
  ; XREF IN: 0xFFF4A80B(Code_Near_Jump), 0xFFF4A89B(Code_Near_Jump)
  FFF4A89E  3F6C08            rtsd    #20h, r6-r12
