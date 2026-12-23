; ============================================================================
; Function: sub_FFF4D6DB
; Address:  0xFFF4D6DB - 0xFFF4D72C (size=81 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF261DA (sub_FFF261D8) [Code_Near_Call]
; Callees (4):
;   -> 0xFFF57405 (sub_FFF57405) [Code_Near_Call]
;   -> 0xFFF5A82B (sub_FFF5A82B) [Code_Near_Call]
;   -> 0xFFF57629 (sub_FFF57629) [Code_Near_Call]
;   -> 0xFFF57B6D (sub_FFF57B6D) [Code_Near_Call]
; Strings referenced (1):
;   0xFFF9EEC5: '        '
; ============================================================================

sub_FFF4D6DB:
  ; XREF IN: 0xFFF261DA(Code_Near_Call)
  FFF4D6DB  7EA6              push.l  r6
  FFF4D6DD  6080              sub     #8, sp
  FFF4D6DF  05269D00          bsr.a   sub_FFF57405  ; XREF OUT: 0xFFF57405:sub_FFF57405
  FFF4D6E3  EF16              mov.l   r1, r6
  FFF4D6E5  FB22C5EEF9FF      mov.l   #asc_FFF9EEC5, r2; "        "  ; XREF OUT: 0xFFF9EEC5:asc_FFF9EEC5
  FFF4D6EB  EF01              mov.l   sp, r1
  FFF4D6ED  6683              mov.l   #8, r3
  FFF4D6EF  7F8F              smovf
  FFF4D6F1  053AD100          bsr.a   sub_FFF5A82B  ; XREF OUT: 0xFFF5A82B:sub_FFF5A82B
  FFF4D6F5  6101              cmp     #0, r1
  FFF4D6F7  16                beq.s   loc_FFF4D6FD  ; XREF OUT: 0xFFF4D6FD:loc_FFF4D6FD
  FFF4D6F8  6631              mov.l   #3, r1
  FFF4D6FA  3F6603            rtsd    #0Ch, r6-r6
loc_FFF4D6FD:
  ; XREF IN: 0xFFF4D6F7(Code_Near_Jump)
  FFF4D6FD  052C9F00          bsr.a   sub_FFF57629  ; XREF OUT: 0xFFF57629:sub_FFF57629
  FFF4D701  6101              cmp     #0, r1
  FFF4D703  2124              bne.b   loc_FFF4D727  ; XREF OUT: 0xFFF4D727:loc_FFF4D727
  FFF4D705  6126              cmp     #2, r6
  FFF4D707  200C              beq.b   loc_FFF4D713  ; XREF OUT: 0xFFF4D713:loc_FFF4D713
  FFF4D709  6136              cmp     #3, r6
  FFF4D70B  10                beq.s   loc_FFF4D713  ; XREF OUT: 0xFFF4D713:loc_FFF4D713
  FFF4D70C  6146              cmp     #4, r6
  FFF4D70E  15                beq.s   loc_FFF4D713  ; XREF OUT: 0xFFF4D713:loc_FFF4D713
  FFF4D70F  6156              cmp     #5, r6
  FFF4D711  2116              bne.b   loc_FFF4D727  ; XREF OUT: 0xFFF4D727:loc_FFF4D727
loc_FFF4D713:
  ; XREF IN: 0xFFF4D707(Code_Near_Jump), 0xFFF4D70B(Code_Near_Jump), 0xFFF4D70E(Code_Near_Jump)
  FFF4D713  FB22CED30000      mov.l   #byte_D3CE, r2  ; XREF OUT: 0x0000D3CE:byte_D3CE
  FFF4D719  EF01              mov.l   sp, r1
  FFF4D71B  0552A400          bsr.a   sub_FFF57B6D  ; XREF OUT: 0xFFF57B6D:sub_FFF57B6D
  FFF4D71F  5805              movu.b  8+var_8[sp], r5
  FFF4D721  6621              mov.l   #2, r1
  FFF4D723  75552F            cmp     #2Fh, r5 ; '/'
  FFF4D726  1B                bne.s   loc_FFF4D729  ; XREF OUT: 0xFFF4D729:loc_FFF4D729
loc_FFF4D727:
  ; XREF IN: 0xFFF4D703(Code_Near_Jump), 0xFFF4D711(Code_Near_Jump)
  FFF4D727  6611              mov.l   #1, r1
loc_FFF4D729:
  ; XREF IN: 0xFFF4D726(Code_Near_Jump)
  FFF4D729  3F6603            rtsd    #0Ch, r6-r6
