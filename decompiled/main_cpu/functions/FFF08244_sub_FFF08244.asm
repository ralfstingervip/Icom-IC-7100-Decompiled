; ============================================================================
; Function: sub_FFF08244
; Address:  0xFFF08244 - 0xFFF082E7 (size=163 bytes, chunks=1)
; Callees (7):
;   -> 0xFFF1D6DD (sub_FFF1D6DD) [Code_Near_Call]
;   -> 0xFFF435AA (sub_FFF435AA) [Code_Near_Call]
;   -> 0xFFF3EC46 (sub_FFF3EC46) [Code_Near_Call]
;   -> 0xFFF3E934 (sub_FFF3E934) [Code_Near_Call]
;   -> 0xFFF3EA12 (sub_FFF3EA12) [Code_Near_Call]
;   -> 0xFFF3EEF8 (sub_FFF3EEF8) [Code_Near_Call]
;   -> 0xFFF06EFF (sub_FFF06EFF) [Code_Near_Call]
; ============================================================================

sub_FFF08244:
  ; XREF IN: 0xFFF7D734(Data_Offset)
  FFF08244  6601              mov.l   #0, r1
  FFF08246  0E                bra.s   loc_FFF0824C  ; XREF OUT: 0xFFF0824C:loc_FFF0824C
loc_FFF08247:
  ; XREF IN: 0xFFF7D744(Data_Offset)
  FFF08247  6611              mov.l   #1, r1
  FFF08249  0B                bra.s   loc_FFF0824C  ; XREF OUT: 0xFFF0824C:loc_FFF0824C
loc_FFF0824A:
  ; XREF IN: 0xFFF7D754(Data_Offset)
  FFF0824A  6621              mov.l   #2, r1
loc_FFF0824C:
  ; XREF IN: 0xFFF08246(Code_Near_Jump), 0xFFF08249(Code_Near_Jump)
  FFF0824C  6E67              pushm   r6-r7
  FFF0824E  FB52BED30000      mov.l   #byte_D3BE, r5  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF08254  5B17              movu.b  r1, r7
  FFF08256  6626              mov.l   #2, r6
  FFF08258  F457              btst    #7, [r5].b
  FFF0825A  3B8800            bne.w   loc_FFF082E2  ; XREF OUT: 0xFFF082E2:loc_FFF082E2
  FFF0825D  FB42ADD50000      mov.l   #byte_D5AD, r4  ; XREF OUT: 0x0000D5AD:byte_D5AD
  FFF08263  5845              movu.b  [r4], r5
  FFF08265  6105              cmp     #0, r5
  FFF08267  217B              bne.b   loc_FFF082E2  ; XREF OUT: 0xFFF082E2:loc_FFF082E2
  FFF08269  FB52A8D50000      mov.l   #byte_D5A8, r5  ; XREF OUT: 0x0000D5A8:byte_D5A8
  FFF0826F  F457              btst    #7, [r5].b
  FFF08271  201C              beq.b   loc_FFF0828D  ; XREF OUT: 0xFFF0828D:loc_FFF0828D
  FFF08273  056A5401          bsr.a   sub_FFF1D6DD  ; XREF OUT: 0xFFF1D6DD:sub_FFF1D6DD
  FFF08277  6151              cmp     #5, r1
  FFF08279  2114              bne.b   loc_FFF0828D  ; XREF OUT: 0xFFF0828D:loc_FFF0828D
  FFF0827B  FB52BFD30000      mov.l   #byte_D3BF, r5  ; XREF OUT: 0x0000D3BF:byte_D3BF
  FFF08281  B15C              movu.b  5[r5], r4
  FFF08283  6DD4              shll    #1Dh, r4
  FFF08285  69E4              shlr    #1Eh, r4
  FFF08287  5B44              movu.b  r4, r4
  FFF08289  4774              cmp     r7, r4
  FFF0828B  2157              bne.b   loc_FFF082E2  ; XREF OUT: 0xFFF082E2:loc_FFF082E2
loc_FFF0828D:
  ; XREF IN: 0xFFF08271(Code_Near_Jump), 0xFFF08279(Code_Near_Jump)
  FFF0828D  FB4282B90000      mov.l   #byte_B982, r4  ; XREF OUT: 0x0000B982:byte_B982
  FFF08293  5A45B105          movu.b  5B1h[r4], r5
  FFF08297  6105              cmp     #0, r5
  FFF08299  2149              bne.b   loc_FFF082E2  ; XREF OUT: 0xFFF082E2:loc_FFF082E2
  FFF0829B  050FB303          bsr.a   sub_FFF435AA  ; XREF OUT: 0xFFF435AA:sub_FFF435AA
  FFF0829F  6101              cmp     #0, r1
  FFF082A1  2141              bne.b   loc_FFF082E2  ; XREF OUT: 0xFFF082E2:loc_FFF082E2
  FFF082A3  FB32C1D50000      mov.l   #byte_D5C1, r3  ; XREF OUT: 0x0000D5C1:byte_D5C1
  FFF082A9  B13D              movu.b  5[r3], r5
  FFF082AB  6601              mov.l   #0, r1
  FFF082AD  FDDD56            shll    #1Dh, r5, r6
  FFF082B0  05966903          bsr.a   sub_FFF3EC46  ; XREF OUT: 0xFFF3EC46:sub_FFF3EC46
  FFF082B4  05806603          bsr.a   sub_FFF3E934  ; XREF OUT: 0xFFF3E934:sub_FFF3E934
  FFF082B8  055A6703          bsr.a   sub_FFF3EA12  ; XREF OUT: 0xFFF3EA12:sub_FFF3EA12
  FFF082BC  FB32C1D50000      mov.l   #byte_D5C1, r3  ; XREF OUT: 0x0000D5C1:byte_D5C1
  FFF082C2  B13C              movu.b  5[r3], r4
  FFF082C4  EF75              mov.l   r7, r5
  FFF082C6  6435              and     #3, r5
  FFF082C8  7624F900          and     #0F9h, r4
  FFF082CC  6C15              shll    #1, r5
  FFF082CE  5754              or      r5, r4
  FFF082D0  69E6              shlr    #1Eh, r6
  FFF082D2  813C              mov.b   r4, 5[r3]
  FFF082D4  05246C03          bsr.a   sub_FFF3EEF8  ; XREF OUT: 0xFFF3EEF8:sub_FFF3EEF8
  FFF082D8  5B64              movu.b  r6, r4
  FFF082DA  4774              cmp     r7, r4
  FFF082DC  14                beq.s   loc_FFF082E0  ; XREF OUT: 0xFFF082E0:loc_FFF082E0
  FFF082DD  3922EC            bsr.w   sub_FFF06EFF  ; XREF OUT: 0xFFF06EFF:sub_FFF06EFF
loc_FFF082E0:
  ; XREF IN: 0xFFF082DC(Code_Near_Jump)
  FFF082E0  6606              mov.l   #0, r6
loc_FFF082E2:
  ; XREF IN: 0xFFF0825A(Code_Near_Jump), 0xFFF08267(Code_Near_Jump), 0xFFF0828B(Code_Near_Jump), 0xFFF08299(Code_Near_Jump), 0xFFF082A1(Code_Near_Jump)
  FFF082E2  EF61              mov.l   r6, r1
  FFF082E4  3F6702            rtsd    #8, r6-r7
