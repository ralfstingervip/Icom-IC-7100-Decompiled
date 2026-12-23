; ============================================================================
; Function: sub_FFF16738
; Address:  0xFFF16738 - 0xFFF167A1 (size=105 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF241A5 (sub_FFF2418E) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF16649 (sub_FFF16649) [Code_Near_Call]
;   -> 0xFFF14587 (sub_FFF14587) [Code_Near_Call]
;   -> 0xFFF4DE08 (sub_FFF4DE08) [Code_Near_Call]
; ============================================================================

sub_FFF16738:
  ; XREF IN: 0xFFF241A5(Code_Near_Call)
  FFF16738  7EA6              push.l  r6
  FFF1673A  6040              sub     #4, sp
  FFF1673C  FB422EADF9FF      mov.l   #unk_FFF9AD2E, r4  ; XREF OUT: 0xFFF9AD2E:unk_FFF9AD2E
  FFF16742  5B11              movu.b  r1, r1
  FFF16744  FB6250050000      mov.l   #byte_550, r6  ; XREF OUT: 0x00000550:byte_550
  FFF1674A  FEC145            movu.b  [r1, r4], r5
  FFF1674D  5964AE            movu.b  0AEh[r6], r4
  FFF16750  FB22FA050000      mov.l   #byte_5FA, r2  ; XREF OUT: 0x000005FA:byte_5FA
  FFF16756  FE0425            mov.b   r5, [r4, r2]
  FFF16759  6134              cmp     #3, r4
  FFF1675B  2807              bge.b   loc_FFF16762  ; XREF OUT: 0xFFF16762:loc_FFF16762
  FFF1675D  6214              add     #1, r4
  FFF1675F  C764AE            mov.b   r4, 0AEh[r6]
loc_FFF16762:
  ; XREF IN: 0xFFF1675B(Code_Near_Jump)
  FFF16762  6643              mov.l   #4, r3
  FFF16764  EF24              mov.l   r2, r4
loc_FFF16766:
  ; XREF IN: 0xFFF16770(Code_Near_Jump)
  FFF16766  5845              movu.b  [r4], r5
  FFF16768  6195              cmp     #9, r5
  FFF1676A  2A27              bgt.b   loc_FFF16791  ; XREF OUT: 0xFFF16791:loc_FFF16791
  FFF1676C  6214              add     #1, r4
  FFF1676E  6013              sub     #1, r3
  FFF16770  21F6              bne.b   loc_FFF16766  ; XREF OUT: 0xFFF16766:loc_FFF16766
  FFF16772  5825              movu.b  [r2], r5
  FFF16774  EF01              mov.l   sp, r1
  FFF16776  63A5              mul     #0Ah, r5
  FFF16778  492501            add     1[r2], r5
  FFF1677B  C305              mov.b   r5, 4+var_4[sp]
  FFF1677D  B0A5              movu.b  2[r2], r5
  FFF1677F  63A5              mul     #0Ah, r5
  FFF16781  492503            add     3[r2], r5
  FFF16784  800D              mov.b   r5, 4+var_3[sp]
  FFF16786  39C3FE            bsr.w   sub_FFF16649  ; XREF OUT: 0xFFF16649:sub_FFF16649
  FFF16789  6101              cmp     #0, r1
  FFF1678B  1E                bne.s   loc_FFF16791  ; XREF OUT: 0xFFF16791:loc_FFF16791
  FFF1678C  F964AF01          mov.b   #1, 0AFh[r6]
  FFF16790  0D                bra.s   loc_FFF16795  ; XREF OUT: 0xFFF16795:loc_FFF16795
loc_FFF16791:
  ; XREF IN: 0xFFF1676A(Code_Near_Jump), 0xFFF1678B(Code_Near_Jump)
  FFF16791  F964AF00          mov.b   #0, 0AFh[r6]
loc_FFF16795:
  ; XREF IN: 0xFFF16790(Code_Near_Jump)
  FFF16795  6601              mov.l   #0, r1
  FFF16797  39F0DD            bsr.w   sub_FFF14587  ; XREF OUT: 0xFFF14587:sub_FFF14587
  FFF1679A  056E7603          bsr.a   sub_FFF4DE08  ; XREF OUT: 0xFFF4DE08:sub_FFF4DE08
  FFF1679E  3F6602            rtsd    #8, r6-r6
