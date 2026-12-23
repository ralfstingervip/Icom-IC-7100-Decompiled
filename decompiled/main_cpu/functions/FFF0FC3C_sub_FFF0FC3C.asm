; ============================================================================
; Function: sub_FFF0FC3C
; Address:  0xFFF0FC3C - 0xFFF0FCB8 (size=124 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF0F683 (sub_FFF0F487) [Code_Near_Call]
; Callees (9):
;   -> 0xFFF10DB6 (sub_FFF10DB6) [Code_Near_Call]
;   -> 0xFFF10DB9 (sub_FFF10DB9) [Code_Near_Call]
;   -> 0xFFF10DEE (sub_FFF10DEE) [Code_Near_Call]
;   -> 0xFFF11D35 (sub_FFF11D35) [Code_Near_Call]
;   -> 0xFFF11A3B (sub_FFF11A3B) [Code_Near_Call]
;   -> 0xFFF0FED0 (sub_FFF0FED0) [Code_Near_Call]
;   -> 0xFFF0FE8B (sub_FFF0FE8B) [Code_Near_Call]
;   -> 0xFFF3D0BA (sub_FFF3D0BA) [Code_Near_Call]
;   -> 0xFFF0F3E5 (sub_FFF0F3E5) [Code_Near_Call]
; ============================================================================

sub_FFF0FC3C:
  ; XREF IN: 0xFFF0F683(Code_Near_Call)
  FFF0FC3C  7EA6              push.l  r6
  FFF0FC3E  FB5228D90000      mov.l   #byte_D928, r5  ; XREF OUT: 0x0000D928:byte_D928
  FFF0FC44  5854              movu.b  [r5], r4
  FFF0FC46  FB628072F8FF      mov.l   #unk_FFF87280, r6  ; XREF OUT: 0xFFF87280:unk_FFF87280
  FFF0FC4C  6C54              shll    #5, r4
  FFF0FC4E  4B46              add     r4, r6
  FFF0FC50  B169              movu.b  5[r6], r1
  FFF0FC52  396411            bsr.w   sub_FFF10DB6  ; XREF OUT: 0xFFF10DB6:sub_FFF10DB6
  FFF0FC55  396411            bsr.w   sub_FFF10DB9  ; XREF OUT: 0xFFF10DB9:sub_FFF10DB9
  FFF0FC58  399611            bsr.w   sub_FFF10DEE  ; XREF OUT: 0xFFF10DEE:sub_FFF10DEE
  FFF0FC5B  6101              cmp     #0, r1
  FFF0FC5D  2058              beq.b   loc_FFF0FCB5  ; XREF OUT: 0xFFF0FCB5:loc_FFF0FCB5
  FFF0FC5F  05D62000          bsr.a   sub_FFF11D35  ; XREF OUT: 0xFFF11D35:sub_FFF11D35
  FFF0FC63  6101              cmp     #0, r1
  FFF0FC65  10                beq.s   loc_FFF0FC6D  ; XREF OUT: 0xFFF0FC6D:loc_FFF0FC6D
  FFF0FC66  05D51D00          bsr.a   sub_FFF11A3B  ; XREF OUT: 0xFFF11A3B:sub_FFF11A3B
  FFF0FC6A  3F6601            rtsd    #4, r6-r6
loc_FFF0FC6D:
  ; XREF IN: 0xFFF0FC65(Code_Near_Jump)
  FFF0FC6D  B164              movu.b  4[r6], r4
  FFF0FC6F  FB525D8D0000      mov.l   #byte_8D5D, r5  ; XREF OUT: 0x00008D5D:byte_8D5D
  FFF0FC75  EC61              mov.l   [r6], r1
  FFF0FC77  F457              btst    #7, [r5].b
  FFF0FC79  FCDB52            scgeu.l r5
  FFF0FC7C  6040              sub     #4, sp
  FFF0FC7E  6124              cmp     #2, r4
  FFF0FC80  2115              bne.b   loc_FFF0FC95  ; XREF OUT: 0xFFF0FC95:loc_FFF0FC95
  FFF0FC82  FBF2598D0000      mov.l   #byte_8D59, r15  ; XREF OUT: 0x00008D59:byte_8D59
  FFF0FC88  58F4              movu.b  [r15], r4
  FFF0FC8A  BA63              movu.w  10h[r6], r3
  FFF0FC8C  B9E2              movu.w  0Ch[r6], r2
  FFF0FC8E  C305              mov.b   r5, 4+var_4[sp]
  FFF0FC90  394002            bsr.w   sub_FFF0FED0  ; XREF OUT: 0xFFF0FED0:sub_FFF0FED0
  FFF0FC93  2E13              bra.b   loc_FFF0FCA6  ; XREF OUT: 0xFFF0FCA6:loc_FFF0FCA6
loc_FFF0FC95:
  ; XREF IN: 0xFFF0FC80(Code_Near_Jump)
  FFF0FC95  FBF2598D0000      mov.l   #byte_8D59, r15  ; XREF OUT: 0x00008D59:byte_8D59
  FFF0FC9B  B463              movu.b  10h[r6], r3
  FFF0FC9D  B362              movu.b  0Ch[r6], r2
  FFF0FC9F  58F4              movu.b  [r15], r4
  FFF0FCA1  C305              mov.b   r5, 4+var_4[sp]
  FFF0FCA3  39E801            bsr.w   sub_FFF0FE8B  ; XREF OUT: 0xFFF0FE8B:sub_FFF0FE8B
loc_FFF0FCA6:
  ; XREF IN: 0xFFF0FC93(Code_Near_Jump)
  FFF0FCA6  6240              add     #4, sp
  FFF0FCA8  6101              cmp     #0, r1
  FFF0FCAA  10                beq.s   loc_FFF0FCB2  ; XREF OUT: 0xFFF0FCB2:loc_FFF0FCB2
  FFF0FCAB  050FD402          bsr.a   sub_FFF3D0BA  ; XREF OUT: 0xFFF3D0BA:sub_FFF3D0BA
  FFF0FCAF  3F6601            rtsd    #4, r6-r6
loc_FFF0FCB2:
  ; XREF IN: 0xFFF0FCAA(Code_Near_Jump)
  FFF0FCB2  3933F7            bsr.w   sub_FFF0F3E5  ; XREF OUT: 0xFFF0F3E5:sub_FFF0F3E5
loc_FFF0FCB5:
  ; XREF IN: 0xFFF0FC5D(Code_Near_Jump)
  FFF0FCB5  3F6601            rtsd    #4, r6-r6
