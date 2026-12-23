; ============================================================================
; Function: sub_FFF6AE00
; Address:  0xFFF6AE00 - 0xFFF6AE82 (size=227 bytes, chunks=3)
; Callees (3):
;   -> 0xFFF659E5 (sub_FFF659E5) [Code_Near_Call]
;   -> 0xFFF10FAE (sub_FFF10FAE) [Code_Near_Jump]
;   -> 0xFFF10F6D (sub_FFF10F6D) [Code_Near_Jump]
; ============================================================================

; --- Chunk 0xFFF6AE00..0xFFF6AE82 ---
sub_FFF6AE00:
  ; XREF IN: 0xFFF7FB40(Data_Offset), 0xFFF7FB4C(Data_Offset)
  FFF6AE00  FB42581C0100      mov.l   #byte_11C58, r4  ; XREF OUT: 0x00011C58:byte_11C58
  FFF6AE06  5845              movu.b  [r4], r5
  FFF6AE08  6105              cmp     #0, r5
  FFF6AE0A  2177              bne.b   loc_FFF6AE81  ; XREF OUT: 0xFFF6AE81:loc_FFF6AE81
  FFF6AE0C  05D9ABFF          bsr.a   sub_FFF659E5  ; XREF OUT: 0xFFF659E5:sub_FFF659E5
  FFF6AE10  6101              cmp     #0, r1
  FFF6AE12  12                beq.s   loc_FFF6AE1C  ; XREF OUT: 0xFFF6AE1C:loc_FFF6AE1C
  FFF6AE13  6603              mov.l   #0, r3
  FFF6AE15  6612              mov.l   #1, r2
  FFF6AE17  75413E            mov.l   #3Eh, r1 ; '>'
  FFF6AE1A  2E22              bra.b   loc_FFF6AE3C  ; XREF OUT: 0xFFF6AE3C:loc_FFF6AE3C
loc_FFF6AE1C:
  ; XREF IN: 0xFFF6AE12(Code_Near_Jump)
  FFF6AE1C  FB4220340000      mov.l   #byte_3420, r4  ; XREF OUT: 0x00003420:byte_3420
  FFF6AE22  5C45              movu.w  [r4], r5
  FFF6AE24  6105              cmp     #0, r5
  FFF6AE26  2137              bne.b   loc_FFF6AE5D  ; XREF OUT: 0xFFF6AE5D:loc_FFF6AE5D
  FFF6AE28  FB4210210000      mov.l   #byte_2110, r4  ; XREF OUT: 0x00002110:byte_2110
  FFF6AE2E  EC45              mov.l   [r4], r5
  FFF6AE30  755565            cmp     #65h, r5 ; 'e'
  FFF6AE33  290D              blt.b   loc_FFF6AE40  ; XREF OUT: 0xFFF6AE40:loc_FFF6AE40
  FFF6AE35  6603              mov.l   #0, r3
  FFF6AE37  6612              mov.l   #1, r2
  FFF6AE39  75413B            mov.l   #3Bh, r1 ; ';'
loc_FFF6AE3C:
  ; XREF IN: 0xFFF6AE1A(Code_Near_Jump)
  FFF6AE3C  047261FA          bra.a   sub_FFF10FAE  ; XREF OUT: 0xFFF10FAE:sub_FFF10FAE
loc_FFF6AE40:
  ; XREF IN: 0xFFF6AE33(Code_Near_Jump)
  FFF6AE40  FB4233C40000      mov.l   #byte_C433, r4  ; XREF OUT: 0x0000C433:byte_C433
  FFF6AE46  5845              movu.b  [r4], r5
  FFF6AE48  6105              cmp     #0, r5
  FFF6AE4A  2010              beq.b   loc_FFF6AE5A  ; XREF OUT: 0xFFF6AE5A:loc_FFF6AE5A
  FFF6AE4C  FB32718FF6FF      mov.l   #sub_FFF68F71, r3  ; XREF OUT: 0xFFF68F71:sub_FFF68F71
  FFF6AE52  FB220090F6FF      mov.l   #sub_FFF69000, r2  ; XREF OUT: 0xFFF69000:sub_FFF69000
  FFF6AE58  2E1D              bra.b   loc_FFF6AE75  ; XREF OUT: 0xFFF6AE75:loc_FFF6AE75
loc_FFF6AE5A:
  ; XREF IN: 0xFFF6AE4A(Code_Near_Jump)
  FFF6AE5A  3893E1            bra.w   loc_FFF68FED  ; XREF OUT: 0xFFF68FED:loc_FFF68FED
loc_FFF6AE5D:
  ; XREF IN: 0xFFF6AE26(Code_Near_Jump)
  FFF6AE5D  FB4233C40000      mov.l   #byte_C433, r4  ; XREF OUT: 0x0000C433:byte_C433
  FFF6AE63  5845              movu.b  [r4], r5
  FFF6AE65  6105              cmp     #0, r5
  FFF6AE67  2017              beq.b   loc_FFF6AE7E  ; XREF OUT: 0xFFF6AE7E:loc_FFF6AE7E
  FFF6AE69  FB32718FF6FF      mov.l   #sub_FFF68F71, r3  ; XREF OUT: 0xFFF68F71:sub_FFF68F71
  FFF6AE6F  FB226790F6FF      mov.l   #sub_FFF69067, r2  ; XREF OUT: 0xFFF69067:sub_FFF69067
loc_FFF6AE75:
  ; XREF IN: 0xFFF6AE58(Code_Near_Jump)
  FFF6AE75  6604              mov.l   #0, r4
  FFF6AE77  754120            mov.l   #20h, r1 ; ' '
  FFF6AE7A  04F360FA          bra.a   sub_FFF10F6D  ; XREF OUT: 0xFFF10F6D:sub_FFF10F6D
loc_FFF6AE7E:
  ; XREF IN: 0xFFF6AE67(Code_Near_Jump)
  FFF6AE7E  389BE1            bra.w   loc_FFF69019  ; XREF OUT: 0xFFF69019:loc_FFF69019
loc_FFF6AE81:
  ; XREF IN: 0xFFF6AE0A(Code_Near_Jump)
  FFF6AE81  02                rts
; --- Chunk 0xFFF68FED..0xFFF69000 ---
loc_FFF68FED:
  ; XREF IN: 0xFFF6AE5A(Code_Near_Jump), 0xFFF6900C(Data_Offset)
  FFF68FED  FB42571C0100      mov.l   #byte_11C57, r4  ; XREF OUT: 0x00011C57:byte_11C57
  FFF68FF3  F84401            mov.b   #1, [r4]
  FFF68FF6  FB42581C0100      mov.l   #byte_11C58, r4  ; XREF OUT: 0x00011C58:byte_11C58
  FFF68FFC  F84406            mov.b   #6, [r4]
  FFF68FFF  02                rts
; --- Chunk 0xFFF69019..0xFFF69067 ---
loc_FFF69019:
  ; XREF IN: 0xFFF6AE7E(Code_Near_Jump), 0xFFF69073(Data_Offset)
  FFF69019  7EA6              push.l  r6
  FFF6901B  FB42571C0100      mov.l   #byte_11C57, r4  ; XREF OUT: 0x00011C57:byte_11C57
  FFF69021  F84400            mov.b   #0, [r4]
  FFF69024  FB4220340000      mov.l   #byte_3420, r4  ; XREF OUT: 0x00003420:byte_3420
  FFF6902A  5C45              movu.w  [r4], r5
  FFF6902C  FB6260130000      mov.l   #byte_1360, r6  ; XREF OUT: 0x00001360:byte_1360
  FFF69032  6435              and     #3, r5
  FFF69034  751530            mul     #30h, r5 ; '0'
  FFF69037  4B56              add     r5, r6
  FFF69039  B563              movu.b  14h[r6], r3
  FFF6903B  FB12591C0100      mov.l   #byte_11C59, r1  ; XREF OUT: 0x00011C59:byte_11C59
  FFF69041  EF62              mov.l   r6, r2
  FFF69043  7F8F              smovf
  FFF69045  6604              mov.l   #0, r4
  FFF69047  B565              movu.b  14h[r6], r5
  FFF69049  FB12591C0100      mov.l   #byte_11C59, r1  ; XREF OUT: 0x00011C59:byte_11C59
  FFF6904F  FE0514            mov.b   r4, [r5, r1]
  FFF69052  FB42581C0100      mov.l   #byte_11C58, r4  ; XREF OUT: 0x00011C58:byte_11C58
  FFF69058  F8440A            mov.b   #0Ah, [r4]
  FFF6905B  FB42302C0000      mov.l   #byte_2C30, r4  ; XREF OUT: 0x00002C30:byte_2C30
  FFF69061  F84500            mov.w   #0, [r4]
  FFF69064  3F6601            rtsd    #4, r6-r6
