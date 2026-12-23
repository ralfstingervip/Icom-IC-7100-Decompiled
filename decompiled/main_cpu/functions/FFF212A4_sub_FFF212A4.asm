; ============================================================================
; Function: sub_FFF212A4
; Address:  0xFFF212A4 - 0xFFF212DC (size=56 bytes, chunks=1)
; Callers (7):
;   <- 0xFFF1081D (sub_FFF107BA) [Code_Near_Call]
;   <- 0xFFF10AC1 (sub_FFF107BA) [Code_Near_Call]
;   <- 0xFFF10AE9 (sub_FFF107BA) [Code_Near_Call]
;   <- 0xFFF18B89 (sub_FFF18B18) [Code_Near_Call]
;   <- 0xFFF2136A (sub_FFF21368) [Code_Near_Call]
;   <- 0xFFF213F6 (sub_FFF213F4) [Code_Near_Call]
;   <- 0xFFF216F2 (sub_FFF216C7) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF435AA (sub_FFF435AA) [Code_Near_Call]
; ============================================================================

sub_FFF212A4:
  ; XREF IN: 0xFFF1081D(Code_Near_Call), 0xFFF10AC1(Code_Near_Call), 0xFFF10AE9(Code_Near_Call), 0xFFF18B89(Code_Near_Call), 0xFFF2136A(Code_Near_Call), 0xFFF213F6(Code_Near_Call), 0xFFF216F2(Code_Near_Call)
  FFF212A4  7EA6              push.l  r6
  FFF212A6  FB62D9C00000      mov.l   #byte_C0D9, r6  ; XREF OUT: 0x0000C0D9:byte_C0D9
  FFF212AC  5C65              movu.w  [r6], r5
  FFF212AE  755529            cmp     #29h, r5 ; ')'
  FFF212B1  201F              beq.b   loc_FFF212D0  ; XREF OUT: 0xFFF212D0:loc_FFF212D0
  FFF212B3  05F72202          bsr.a   sub_FFF435AA  ; XREF OUT: 0xFFF435AA:sub_FFF435AA
  FFF212B7  6101              cmp     #0, r1
  FFF212B9  2117              bne.b   loc_FFF212D0  ; XREF OUT: 0xFFF212D0:loc_FFF212D0
  FFF212BB  FB4282B90000      mov.l   #byte_B982, r4  ; XREF OUT: 0x0000B982:byte_B982
  FFF212C1  5A45B105          movu.b  5B1h[r4], r5
  FFF212C5  6105              cmp     #0, r5
  FFF212C7  210E              bne.b   loc_FFF212D5  ; XREF OUT: 0xFFF212D5:loc_FFF212D5
  FFF212C9  5A61D801          movu.b  1D8h[r6], r1
  FFF212CD  3F6601            rtsd    #4, r6-r6
loc_FFF212D0:
  ; XREF IN: 0xFFF212B1(Code_Near_Jump), 0xFFF212B9(Code_Near_Jump)
  FFF212D0  6601              mov.l   #0, r1
  FFF212D2  3F6601            rtsd    #4, r6-r6
loc_FFF212D5:
  ; XREF IN: 0xFFF212C7(Code_Near_Jump)
  FFF212D5  5A61D901          movu.b  1D9h[r6], r1
  FFF212D9  3F6601            rtsd    #4, r6-r6
