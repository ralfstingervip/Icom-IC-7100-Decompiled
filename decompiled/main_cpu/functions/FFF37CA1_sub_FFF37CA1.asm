; ============================================================================
; Function: sub_FFF37CA1
; Address:  0xFFF37CA1 - 0xFFF37D61 (size=192 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF2BE7B (sub_FFF2BE7B) [Code_Near_Call]
;   -> 0xFFF1AB07 (sub_FFF1AB07) [Code_Near_Call]
; Strings referenced (1):
;   0xFFF9ED43: 'Direct Input'
; ============================================================================

sub_FFF37CA1:
  ; XREF IN: 0xFFF80024(Data_Offset)
  FFF37CA1  6E6B              pushm   r6-r11
  FFF37CA3  FB42AC070000      mov.l   #byte_7AC, r4  ; XREF OUT: 0x000007AC:byte_7AC
  FFF37CA9  5845              movu.b  [r4], r5
  FFF37CAB  FB9204FEF7FF      mov.l   #unk_FFF7FE04, r9  ; XREF OUT: 0xFFF7FE04:unk_FFF7FE04
  FFF37CB1  751530            mul     #30h, r5 ; '0'
  FFF37CB4  4B59              add     r5, r9
  FFF37CB6  594B02            movu.b  2[r4], r11
  FFF37CB9  FBA2B0070000      mov.l   #byte_7B0, r10  ; XREF OUT: 0x000007B0:byte_7B0
  FFF37CBF  6607              mov.l   #0, r7
loc_FFF37CC1:
  ; XREF IN: 0xFFF37CF1(Code_Near_Jump)
  FFF37CC1  6606              mov.l   #0, r6
  FFF37CC3  6608              mov.l   #0, r8
loc_FFF37CC5:
  ; XREF IN: 0xFFF37CEB(Code_Near_Jump)
  FFF37CC5  5B77              movu.b  r7, r7
  FFF37CC7  459701            cmp     1[r9], r7
  FFF37CCA  2B0A              ble.b   loc_FFF37CD4  ; XREF OUT: 0xFFF37CD4:loc_FFF37CD4
  FFF37CCC  7545FF            mov.l   #-1, r5
  FFF37CCF  FE06A5            mov.b   r5, [r6, r10]
  FFF37CD2  2E0F              bra.b   loc_FFF37CE1  ; XREF OUT: 0xFFF37CE1:loc_FFF37CE1
loc_FFF37CD4:
  ; XREF IN: 0xFFF37CCA(Code_Near_Jump)
  FFF37CD4  ED9505            mov.l   14h[r9], r5
  FFF37CD7  EF71              mov.l   r7, r1
  FFF37CD9  7F15              jsr     r5
  FFF37CDB  6101              cmp     #0, r1
  FFF37CDD  1A                bne.s   loc_FFF37CE7  ; XREF OUT: 0xFFF37CE7:loc_FFF37CE7
  FFF37CDE  FE06A7            mov.b   r7, [r6, r10]
loc_FFF37CE1:
  ; XREF IN: 0xFFF37CD2(Code_Near_Jump)
  FFF37CE1  6216              add     #1, r6
  FFF37CE3  5B66              movu.b  r6, r6
  FFF37CE5  EF68              mov.l   r6, r8
loc_FFF37CE7:
  ; XREF IN: 0xFFF37CDD(Code_Near_Jump)
  FFF37CE7  6217              add     #1, r7
  FFF37CE9  6148              cmp     #4, r8
  FFF37CEB  29DA              blt.b   loc_FFF37CC5  ; XREF OUT: 0xFFF37CC5:loc_FFF37CC5
  FFF37CED  5B77              movu.b  r7, r7
  FFF37CEF  47B7              cmp     r11, r7
  FFF37CF1  2BD0              ble.b   loc_FFF37CC1  ; XREF OUT: 0xFFF37CC1:loc_FFF37CC1
  FFF37CF3  FB7234EDF9FF      mov.l   #unk_FFF9ED34, r7  ; XREF OUT: 0xFFF9ED34:unk_FFF9ED34
  FFF37CF9  FB6243EDF9FF      mov.l   #aDirectInput, r6; "Direct Input"  ; XREF OUT: 0xFFF9ED43:aDirectInput
  FFF37CFF  6649              mov.l   #4, r9
  FFF37D01  FB82B4070000      mov.l   #byte_7B4, r8  ; XREF OUT: 0x000007B4:byte_7B4
loc_FFF37D07:
  ; XREF IN: 0xFFF37D5C(Code_Near_Jump)
  FFF37D07  EF81              mov.l   r8, r1
  FFF37D09  754318            mov.l   #18h, r3
  FFF37D0C  754220            mov.l   #20h, r2 ; ' '
  FFF37D0F  7F88              sstr.b
  FFF37D11  58A4              movu.b  [r10], r4
  FFF37D13  7554FF            cmp     #-1, r4
  FFF37D16  203F              beq.b   loc_FFF37D55  ; XREF OUT: 0xFFF37D55:loc_FFF37D55
  FFF37D18  FB325AB6F9FF      mov.l   #unk_FFF9B65A, r3  ; XREF OUT: 0xFFF9B65A:unk_FFF9B65A
  FFF37D1E  FEC435            movu.b  [r4, r3], r5
  FFF37D21  7155AA            add     #-56h, r5, r5
  FFF37D24  C3A5              mov.b   r5, [r10]
  FFF37D26  6104              cmp     #0, r4
  FFF37D28  2118              bne.b   loc_FFF37D40  ; XREF OUT: 0xFFF37D40:loc_FFF37D40
  FFF37D2A  055141FF          bsr.a   sub_FFF2BE7B  ; XREF OUT: 0xFFF2BE7B:sub_FFF2BE7B
  FFF37D2E  6111              cmp     #1, r1
  FFF37D30  1E                bne.s   loc_FFF37D36  ; XREF OUT: 0xFFF37D36:loc_FFF37D36
  FFF37D31  EF81              mov.l   r8, r1
  FFF37D33  EF72              mov.l   r7, r2
  FFF37D35  0D                bra.s   loc_FFF37D3A  ; XREF OUT: 0xFFF37D3A:loc_FFF37D3A
loc_FFF37D36:
  ; XREF IN: 0xFFF37D30(Code_Near_Jump)
  FFF37D36  EF81              mov.l   r8, r1
  FFF37D38  EF62              mov.l   r6, r2
loc_FFF37D3A:
  ; XREF IN: 0xFFF37D35(Code_Near_Jump)
  FFF37D3A  05CD2DFE          bsr.a   sub_FFF1AB07  ; XREF OUT: 0xFFF1AB07:sub_FFF1AB07
  FFF37D3E  2E17              bra.b   loc_FFF37D55  ; XREF OUT: 0xFFF37D55:loc_FFF37D55
loc_FFF37D40:
  ; XREF IN: 0xFFF37D28(Code_Near_Jump)
  FFF37D40  7145FF            add     #-1, r4, r5
  FFF37D43  FB2237BF0000      mov.l   #byte_BF37, r2  ; XREF OUT: 0x0000BF37:byte_BF37
  FFF37D49  751518            mul     #18h, r5
  FFF37D4C  EF81              mov.l   r8, r1
  FFF37D4E  4B52              add     r5, r2
  FFF37D50  754318            mov.l   #18h, r3
  FFF37D53  7F8F              smovf
loc_FFF37D55:
  ; XREF IN: 0xFFF37D16(Code_Near_Jump), 0xFFF37D3E(Code_Near_Jump)
  FFF37D55  718818            add     #18h, r8, r8
  FFF37D58  621A              add     #1, r10
  FFF37D5A  6019              sub     #1, r9
  FFF37D5C  21AB              bne.b   loc_FFF37D07  ; XREF OUT: 0xFFF37D07:loc_FFF37D07
  FFF37D5E  3F6B06            rtsd    #18h, r6-r11
