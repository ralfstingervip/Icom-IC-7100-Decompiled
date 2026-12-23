; ============================================================================
; Function: sub_FFF1D739
; Address:  0xFFF1D739 - 0xFFF1D825 (size=236 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF1DB54 (sub_FFF1DA7C) [Code_Near_Call]
;   <- 0xFFF20CEF (sub_FFF20CDB) [Code_Near_Call]
;   <- 0xFFF266AF (sub_FFF266AD) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF1D708 (sub_FFF1D708) [Code_Near_Call]
; ============================================================================

sub_FFF1D739:
  ; XREF IN: 0xFFF1DB54(Code_Near_Call), 0xFFF20CEF(Code_Near_Call), 0xFFF266AF(Code_Near_Call)
  FFF1D739  7EA6              push.l  r6
  FFF1D73B  FB42B7D50000      mov.l   #byte_D5B7, r4  ; XREF OUT: 0x0000D5B7:byte_D5B7
  FFF1D741  5845              movu.b  [r4], r5
  FFF1D743  6115              cmp     #1, r5
  FFF1D745  2135              bne.b   loc_FFF1D77A  ; XREF OUT: 0xFFF1D77A:loc_FFF1D77A
  FFF1D747  FB42102C0000      mov.l   #byte_2C10, r4  ; XREF OUT: 0x00002C10:byte_2C10
  FFF1D74D  5845              movu.b  [r4], r5
  FFF1D74F  754637            mov.l   #37h, r6 ; '7'
  FFF1D752  6105              cmp     #0, r5
  FFF1D754  17                beq.s   loc_FFF1D75B  ; XREF OUT: 0xFFF1D75B:loc_FFF1D75B
  FFF1D755  75463B            mov.l   #3Bh, r6 ; ';'
  FFF1D758  38C800            bra.w   loc_FFF1D820  ; XREF OUT: 0xFFF1D820:loc_FFF1D820
loc_FFF1D75B:
  ; XREF IN: 0xFFF1D754(Code_Near_Jump)
  FFF1D75B  B3C5              movu.b  0Eh[r4], r5
  FFF1D75D  6115              cmp     #1, r5
  FFF1D75F  1F                bne.s   loc_FFF1D766  ; XREF OUT: 0xFFF1D766:loc_FFF1D766
  FFF1D760  754638            mov.l   #38h, r6 ; '8'
  FFF1D763  38BD00            bra.w   loc_FFF1D820  ; XREF OUT: 0xFFF1D820:loc_FFF1D820
loc_FFF1D766:
  ; XREF IN: 0xFFF1D75F(Code_Near_Jump)
  FFF1D766  6125              cmp     #2, r5
  FFF1D768  1F                bne.s   loc_FFF1D76F  ; XREF OUT: 0xFFF1D76F:loc_FFF1D76F
  FFF1D769  754639            mov.l   #39h, r6 ; '9'
  FFF1D76C  38B400            bra.w   loc_FFF1D820  ; XREF OUT: 0xFFF1D820:loc_FFF1D820
loc_FFF1D76F:
  ; XREF IN: 0xFFF1D768(Code_Near_Jump)
  FFF1D76F  6135              cmp     #3, r5
  FFF1D771  3BAF00            bne.w   loc_FFF1D820  ; XREF OUT: 0xFFF1D820:loc_FFF1D820
  FFF1D774  75463A            mov.l   #3Ah, r6 ; ':'
  FFF1D777  38A900            bra.w   loc_FFF1D820  ; XREF OUT: 0xFFF1D820:loc_FFF1D820
loc_FFF1D77A:
  ; XREF IN: 0xFFF1D745(Code_Near_Jump)
  FFF1D77A  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF1D780  B95B              movu.w  0Ah[r5], r3
  FFF1D782  6606              mov.l   #0, r6
  FFF1D784  755324            cmp     #24h, r3 ; '$'
  FFF1D787  2B05              ble.b   loc_FFF1D78C  ; XREF OUT: 0xFFF1D78C:loc_FFF1D78C
  FFF1D789  389700            bra.w   loc_FFF1D820  ; XREF OUT: 0xFFF1D820:loc_FFF1D820
loc_FFF1D78C:
  ; XREF IN: 0xFFF1D787(Code_Near_Jump)
  FFF1D78C  FB5220B5F9FF      mov.l   #(asc_FFF9B515+0Bh), r5; ""  ; XREF OUT: 0xFFF9B520
  FFF1D792  FEC356            movu.b  [r3, r5], r6
  FFF1D795  6113              cmp     #1, r3
  FFF1D797  201A              beq.b   loc_FFF1D7B1  ; XREF OUT: 0xFFF1D7B1:loc_FFF1D7B1
  FFF1D799  6123              cmp     #2, r3
  FFF1D79B  2016              beq.b   loc_FFF1D7B1  ; XREF OUT: 0xFFF1D7B1:loc_FFF1D7B1
  FFF1D79D  6193              cmp     #9, r3
  FFF1D79F  2022              beq.b   loc_FFF1D7C1  ; XREF OUT: 0xFFF1D7C1:loc_FFF1D7C1
  FFF1D7A1  61B3              cmp     #0Bh, r3
  FFF1D7A3  2048              beq.b   loc_FFF1D7EB  ; XREF OUT: 0xFFF1D7EB:loc_FFF1D7EB
  FFF1D7A5  755312            cmp     #12h, r3
  FFF1D7A8  205F              beq.b   loc_FFF1D807  ; XREF OUT: 0xFFF1D807:loc_FFF1D807
  FFF1D7AA  755314            cmp     #14h, r3
  FFF1D7AD  2067              beq.b   loc_FFF1D814  ; XREF OUT: 0xFFF1D814:loc_FFF1D814
  FFF1D7AF  2E71              bra.b   loc_FFF1D820  ; XREF OUT: 0xFFF1D820:loc_FFF1D820
loc_FFF1D7B1:
  ; XREF IN: 0xFFF1D797(Code_Near_Jump), 0xFFF1D79B(Code_Near_Jump)
  FFF1D7B1  3957FF            bsr.w   sub_FFF1D708  ; XREF OUT: 0xFFF1D708:sub_FFF1D708
  FFF1D7B4  FB42E5B5F9FF      mov.l   #unk_FFF9B5E5, r4  ; XREF OUT: 0xFFF9B5E5:unk_FFF9B5E5
  FFF1D7BA  FEC145            movu.b  [r1, r4], r5
  FFF1D7BD  4B56              add     r5, r6
  FFF1D7BF  2E61              bra.b   loc_FFF1D820  ; XREF OUT: 0xFFF1D820:loc_FFF1D820
loc_FFF1D7C1:
  ; XREF IN: 0xFFF1D79F(Code_Near_Jump)
  FFF1D7C1  FB52BED30000      mov.l   #byte_D3BE, r5  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF1D7C7  F5574A            btst    #7, 4Ah[r5].b
  FFF1D7CA  2156              bne.b   loc_FFF1D820  ; XREF OUT: 0xFFF1D820:loc_FFF1D820
  FFF1D7CC  F5564A            btst    #6, 4Ah[r5].b
  FFF1D7CF  2051              beq.b   loc_FFF1D820  ; XREF OUT: 0xFFF1D820:loc_FFF1D820
  FFF1D7D1  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF1D7D7  6216              add     #1, r6
  FFF1D7D9  F54732            btst    #7, 32h[r4].b
  FFF1D7DC  2044              beq.b   loc_FFF1D820  ; XREF OUT: 0xFFF1D820:loc_FFF1D820
  FFF1D7DE  594532            movu.b  32h[r4], r5
  FFF1D7E1  6D95              shll    #19h, r5
  FFF1D7E3  69C5              shlr    #1Ch, r5
  FFF1D7E5  6435              and     #3, r5
  FFF1D7E7  2037              beq.b   loc_FFF1D81E  ; XREF OUT: 0xFFF1D81E:loc_FFF1D81E
  FFF1D7E9  2E37              bra.b   loc_FFF1D820  ; XREF OUT: 0xFFF1D820:loc_FFF1D820
loc_FFF1D7EB:
  ; XREF IN: 0xFFF1D7A3(Code_Near_Jump)
  FFF1D7EB  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF1D7F1  F55232            btst    #2, 32h[r5].b
  FFF1D7F4  15                beq.s   loc_FFF1D7F9  ; XREF OUT: 0xFFF1D7F9:loc_FFF1D7F9
  FFF1D7F5  6226              add     #2, r6
  FFF1D7F7  2E29              bra.b   loc_FFF1D820  ; XREF OUT: 0xFFF1D820:loc_FFF1D820
loc_FFF1D7F9:
  ; XREF IN: 0xFFF1D7F4(Code_Near_Jump)
  FFF1D7F9  FB420FD60000      mov.l   #byte_D60F, r4  ; XREF OUT: 0x0000D60F:byte_D60F
  FFF1D7FF  5845              movu.b  [r4], r5
  FFF1D801  6125              cmp     #2, r5
  FFF1D803  201B              beq.b   loc_FFF1D81E  ; XREF OUT: 0xFFF1D81E:loc_FFF1D81E
  FFF1D805  2E1B              bra.b   loc_FFF1D820  ; XREF OUT: 0xFFF1D820:loc_FFF1D820
loc_FFF1D807:
  ; XREF IN: 0xFFF1D7A8(Code_Near_Jump)
  FFF1D807  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF1D80D  F5572F            btst    #7, 2Fh[r5].b
  FFF1D810  210E              bne.b   loc_FFF1D81E  ; XREF OUT: 0xFFF1D81E:loc_FFF1D81E
  FFF1D812  2E0E              bra.b   loc_FFF1D820  ; XREF OUT: 0xFFF1D820:loc_FFF1D820
loc_FFF1D814:
  ; XREF IN: 0xFFF1D7AD(Code_Near_Jump)
  FFF1D814  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF1D81A  F55640            btst    #6, 40h[r5].b
  FFF1D81D  13                beq.s   loc_FFF1D820  ; XREF OUT: 0xFFF1D820:loc_FFF1D820
loc_FFF1D81E:
  ; XREF IN: 0xFFF1D7E7(Code_Near_Jump), 0xFFF1D803(Code_Near_Jump), 0xFFF1D810(Code_Near_Jump)
  FFF1D81E  6216              add     #1, r6
loc_FFF1D820:
  ; XREF IN: 0xFFF1D758(Code_Near_Jump), 0xFFF1D763(Code_Near_Jump), 0xFFF1D76C(Code_Near_Jump), 0xFFF1D771(Code_Near_Jump), 0xFFF1D777(Code_Near_Jump), 0xFFF1D789(Code_Near_Jump), 0xFFF1D7AF(Code_Near_Jump), 0xFFF1D7BF(Code_Near_Jump), ... (+8)
  FFF1D820  5B61              movu.b  r6, r1
  FFF1D822  3F6601            rtsd    #4, r6-r6
