; ============================================================================
; Function: sub_FFF316AD
; Address:  0xFFF316AD - 0xFFF317C2 (size=277 bytes, chunks=1)
; Callers (4):
;   <- 0xFFF09519 (sub_FFF0911D) [Code_Near_Call]
;   <- 0xFFF095A4 (sub_FFF0911D) [Code_Near_Call]
;   <- 0xFFF2E5E8 (sub_FFF38DB3) [Code_Near_Call]
;   <- 0xFFF3BA63 (sub_FFF3BA63) [Code_Near_Call]
; Callees (6):
;   -> 0xFFF2BE7B (sub_FFF2BE7B) [Code_Near_Call]
;   -> 0xFFF1AB07 (sub_FFF1AB07) [Code_Near_Call]
;   -> 0xFFF5BBBF (sub_FFF5BBBF) [Code_Near_Call]
;   -> 0xFFF55E08 (sub_FFF55E08) [Code_Near_Call]
;   -> 0xFFF26150 (sub_FFF26150) [Code_Near_Call]
;   -> 0xFFF559E7 (sub_FFF559E7) [Code_Near_Call]
; Strings referenced (2):
;   0xFFF9EAB6: 'All Memories'
;   0xFFF9EACE: '(No Group)'
; ============================================================================

sub_FFF316AD:
  ; XREF IN: 0xFFF09519(Code_Near_Call), 0xFFF095A4(Code_Near_Call), 0xFFF2E5E8(Code_Near_Call), 0xFFF3BA63(Code_Near_Call)
  FFF316AD  6E67              pushm   r6-r7
  FFF316AF  7100E0            add     #-20h, sp, sp
  FFF316B2  39C9A7            bsr.w   sub_FFF2BE7B  ; XREF OUT: 0xFFF2BE7B:sub_FFF2BE7B
  FFF316B5  FB72E2090000      mov.l   #byte_9E2, r7  ; XREF OUT: 0x000009E2:byte_9E2
  FFF316BB  EF16              mov.l   r1, r6
  FFF316BD  EF71              mov.l   r7, r1
  FFF316BF  754313            mov.l   #13h, r3
  FFF316C2  754220            mov.l   #20h, r2 ; ' '
  FFF316C5  7F88              sstr.b
  FFF316C7  FB4289D10000      mov.l   #byte_D189, r4  ; XREF OUT: 0x0000D189:byte_D189
  FFF316CD  5845              movu.b  [r4], r5
  FFF316CF  6105              cmp     #0, r5
  FFF316D1  2012              beq.b   loc_FFF316E3  ; XREF OUT: 0xFFF316E3:loc_FFF316E3
  FFF316D3  6115              cmp     #1, r5
  FFF316D5  2020              beq.b   loc_FFF316F5  ; XREF OUT: 0xFFF316F5:loc_FFF316F5
  FFF316D7  6125              cmp     #2, r5
  FFF316D9  2038              beq.b   loc_FFF31711  ; XREF OUT: 0xFFF31711:loc_FFF31711
  FFF316DB  6135              cmp     #3, r5
  FFF316DD  3A9D00            beq.w   loc_FFF3177A  ; XREF OUT: 0xFFF3177A:loc_FFF3177A
  FFF316E0  38DF00            bra.w   loc_FFF317BF  ; XREF OUT: 0xFFF317BF:loc_FFF317BF
loc_FFF316E3:
  ; XREF IN: 0xFFF316D1(Code_Near_Jump)
  FFF316E3  FB42FC080000      mov.l   #byte_8FC, r4  ; XREF OUT: 0x000008FC:byte_8FC
  FFF316E9  F944E300          mov.b   #0, 0E3h[r4]
  FFF316ED  FB22AAEAF9FF      mov.l   #aOff_0, r2; "OFF"  ; XREF OUT: 0xFFF9EAAA:aOff_0
  FFF316F3  2E5F              bra.b   loc_FFF31752  ; XREF OUT: 0xFFF31752:loc_FFF31752
loc_FFF316F5:
  ; XREF IN: 0xFFF316D5(Code_Near_Jump)
  FFF316F5  FB42FC080000      mov.l   #byte_8FC, r4  ; XREF OUT: 0x000008FC:byte_8FC
  FFF316FB  F944E300          mov.b   #0, 0E3h[r4]
  FFF316FF  FB22B1EAF9FF      mov.l   #unk_FFF9EAB1, r2  ; XREF OUT: 0xFFF9EAB1:unk_FFF9EAB1
  FFF31705  6106              cmp     #0, r6
  FFF31707  214B              bne.b   loc_FFF31752  ; XREF OUT: 0xFFF31752:loc_FFF31752
  FFF31709  FB22AEEAF9FF      mov.l   #aRx_2, r2; "RX"  ; XREF OUT: 0xFFF9EAAE:aRx_2
  FFF3170F  2E43              bra.b   loc_FFF31752  ; XREF OUT: 0xFFF31752:loc_FFF31752
loc_FFF31711:
  ; XREF IN: 0xFFF316D9(Code_Near_Jump)
  FFF31711  B04B              movu.b  1[r4], r3
  FFF31713  6103              cmp     #0, r3
  FFF31715  200E              beq.b   loc_FFF31723  ; XREF OUT: 0xFFF31723:loc_FFF31723
  FFF31717  FB42FC080000      mov.l   #byte_8FC, r4  ; XREF OUT: 0x000008FC:byte_8FC
  FFF3171D  6113              cmp     #1, r3
  FFF3171F  2020              beq.b   loc_FFF3173F  ; XREF OUT: 0xFFF3173F:loc_FFF3173F
  FFF31721  2E3A              bra.b   loc_FFF3175B  ; XREF OUT: 0xFFF3175B:loc_FFF3175B
loc_FFF31723:
  ; XREF IN: 0xFFF31715(Code_Near_Jump)
  FFF31723  FB42FC080000      mov.l   #byte_8FC, r4  ; XREF OUT: 0x000008FC:byte_8FC
  FFF31729  F944E300          mov.b   #0, 0E3h[r4]
  FFF3172D  FB22C3EAF9FF      mov.l   #unk_FFF9EAC3, r2  ; XREF OUT: 0xFFF9EAC3:unk_FFF9EAC3
  FFF31733  6106              cmp     #0, r6
  FFF31735  211D              bne.b   loc_FFF31752  ; XREF OUT: 0xFFF31752:loc_FFF31752
  FFF31737  FB22B6EAF9FF      mov.l   #aAllMemories, r2; "All Memories"  ; XREF OUT: 0xFFF9EAB6:aAllMemories
  FFF3173D  2E15              bra.b   loc_FFF31752  ; XREF OUT: 0xFFF31752:loc_FFF31752
loc_FFF3173F:
  ; XREF IN: 0xFFF3171F(Code_Near_Jump)
  FFF3173F  F944E300          mov.b   #0, 0E3h[r4]
  FFF31743  FB22D9EAF9FF      mov.l   #unk_FFF9EAD9, r2  ; XREF OUT: 0xFFF9EAD9:unk_FFF9EAD9
  FFF31749  6106              cmp     #0, r6
  FFF3174B  1F                bne.s   loc_FFF31752  ; XREF OUT: 0xFFF31752:loc_FFF31752
  FFF3174C  FB22CEEAF9FF      mov.l   #aNoGroup, r2; "(No Group)"  ; XREF OUT: 0xFFF9EACE:aNoGroup
loc_FFF31752:
  ; XREF IN: 0xFFF316F3(Code_Near_Jump), 0xFFF31707(Code_Near_Jump), 0xFFF3170F(Code_Near_Jump), 0xFFF31735(Code_Near_Jump), 0xFFF3173D(Code_Near_Jump), 0xFFF3174B(Code_Near_Jump)
  FFF31752  EF71              mov.l   r7, r1
  FFF31754  05B393FE          bsr.a   sub_FFF1AB07  ; XREF OUT: 0xFFF1AB07:sub_FFF1AB07
  FFF31758  3F670A            rtsd    #28h, r6-r7 ; '('
loc_FFF3175B:
  ; XREF IN: 0xFFF31721(Code_Near_Jump)
  FFF3175B  F944E302          mov.b   #2, 0E3h[r4]
  FFF3175F  71353F            add     #3Fh, r3, r5 ; '?'
  FFF31762  FB42E0090000      mov.l   #byte_9E0, r4  ; XREF OUT: 0x000009E0:byte_9E0
  FFF31768  6013              sub     #1, r3
  FFF3176A  C345              mov.b   r5, [r4]
  FFF3176C  3C413A            mov.b   #3Ah, 1[r4] ; ':'
  FFF3176F  EF71              mov.l   r7, r1
  FFF31771  5B32              movu.b  r3, r2
  FFF31773  054CA402          bsr.a   sub_FFF5BBBF  ; XREF OUT: 0xFFF5BBBF:sub_FFF5BBBF
  FFF31777  3F670A            rtsd    #28h, r6-r7 ; '('
loc_FFF3177A:
  ; XREF IN: 0xFFF316DD(Code_Near_Jump)
  FFF3177A  B04A              movu.b  1[r4], r2
  FFF3177C  B0C3              movu.b  2[r4], r3
  FFF3177E  EF01              mov.l   sp, r1
  FFF31780  05884602          bsr.a   sub_FFF55E08  ; XREF OUT: 0xFFF55E08:sub_FFF55E08
  FFF31784  FB42FC080000      mov.l   #byte_8FC, r4  ; XREF OUT: 0x000008FC:byte_8FC
  FFF3178A  F944E301          mov.b   #1, 0E3h[r4]
  FFF3178E  71010E            add     #20h+var_12, sp, r1
  FFF31791  754210            mov.l   #10h, r2
  FFF31794  05BC49FF          bsr.a   sub_FFF26150  ; XREF OUT: 0xFFF26150:sub_FFF26150
  FFF31798  6101              cmp     #0, r1
  FFF3179A  210F              bne.b   loc_FFF317A9  ; XREF OUT: 0xFFF317A9:loc_FFF317A9
  FFF3179C  EF71              mov.l   r7, r1
  FFF3179E  71020E            add     #20h+var_12, sp, r2
  FFF317A1  754310            mov.l   #10h, r3
  FFF317A4  7F8F              smovf
  FFF317A6  3F670A            rtsd    #28h, r6-r7 ; '('
loc_FFF317A9:
  ; XREF IN: 0xFFF3179A(Code_Near_Jump)
  FFF317A9  FB42FC080000      mov.l   #byte_8FC, r4  ; XREF OUT: 0x000008FC:byte_8FC
  FFF317AF  F944E303          mov.b   #3, 0E3h[r4]
  FFF317B3  71030B            add     #20h+var_15, sp, r3
  FFF317B6  710208            add     #20h+var_18, sp, r2
  FFF317B9  EF71              mov.l   r7, r1
  FFF317BB  052C4202          bsr.a   sub_FFF559E7  ; XREF OUT: 0xFFF559E7:sub_FFF559E7
loc_FFF317BF:
  ; XREF IN: 0xFFF316E0(Code_Near_Jump)
  FFF317BF  3F670A            rtsd    #28h, r6-r7
