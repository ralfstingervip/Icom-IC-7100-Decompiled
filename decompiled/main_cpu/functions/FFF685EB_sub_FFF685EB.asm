; ============================================================================
; Function: sub_FFF685EB
; Address:  0xFFF685EB - 0xFFF6864E (size=99 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF67D84 (sub_FFF67B96) [Code_Near_Call]
;   <- 0xFFF68226 (sub_FFF680B6) [Code_Near_Call]
;   <- 0xFFF683FD (sub_FFF68448) [Code_Near_Call]
; Callees (4):
;   -> 0xFFF7B5FB (sub_FFF7B5FB) [Code_Near_Call]
;   -> 0xFFF4F7BB (sub_FFF4F7BB) [Code_Near_Call]
;   -> 0xFFF28801 (sub_FFF28801) [Code_Near_Call]
;   -> 0xFFF6B9D2 (sub_FFF6B9D2) [Code_Near_Call]
; ============================================================================

sub_FFF685EB:
  ; XREF IN: 0xFFF67D84(Code_Near_Call), 0xFFF68226(Code_Near_Call), 0xFFF683FD(Code_Near_Call)
  FFF685EB  6E67              pushm   r6-r7
  FFF685ED  EF26              mov.l   r2, r6
  FFF685EF  EF17              mov.l   r1, r7
  FFF685F1  72228000          add     #80h, r2, r2
  FFF685F5  72118000          add     #80h, r1, r1
  FFF685F9  6693              mov.l   #9, r3
  FFF685FB  05003001          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF685FF  6101              cmp     #0, r1
  FFF68601  2024              beq.b   loc_FFF68625  ; XREF OUT: 0xFFF68625:loc_FFF68625
  FFF68603  05B871FE          bsr.a   sub_FFF4F7BB  ; XREF OUT: 0xFFF4F7BB:sub_FFF4F7BB
  FFF68607  FB52D91A0100      mov.l   #byte_11AD9, r5  ; XREF OUT: 0x00011AD9:byte_11AD9
  FFF6860D  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF68613  F854FF            mov.b   #-1, [r5]
  FFF68616  B94D              movu.w  0Ah[r4], r5
  FFF68618  755536            cmp     #36h, r5 ; '6'
  FFF6861B  2127              bne.b   loc_FFF68642  ; XREF OUT: 0xFFF68642:loc_FFF68642
  FFF6861D  6602              mov.l   #0, r2
  FFF6861F  EF21              mov.l   r2, r1
  FFF68621  05E001FC          bsr.a   sub_FFF28801  ; XREF OUT: 0xFFF28801:sub_FFF28801
loc_FFF68625:
  ; XREF IN: 0xFFF68601(Code_Near_Jump)
  FFF68625  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF6862B  B94D              movu.w  0Ah[r4], r5
  FFF6862D  755536            cmp     #36h, r5 ; '6'
  FFF68630  2112              bne.b   loc_FFF68642  ; XREF OUT: 0xFFF68642:loc_FFF68642
  FFF68632  EF62              mov.l   r6, r2
  FFF68634  6601              mov.l   #0, r1
  FFF68636  059C3300          bsr.a   sub_FFF6B9D2  ; XREF OUT: 0xFFF6B9D2:sub_FFF6B9D2
  FFF6863A  6602              mov.l   #0, r2
  FFF6863C  EF21              mov.l   r2, r1
  FFF6863E  05C301FC          bsr.a   sub_FFF28801  ; XREF OUT: 0xFFF28801:sub_FFF28801
loc_FFF68642:
  ; XREF IN: 0xFFF6861B(Code_Near_Jump), 0xFFF68630(Code_Near_Jump)
  FFF68642  EF62              mov.l   r6, r2
  FFF68644  EF71              mov.l   r7, r1
  FFF68646  7543BC            mov.l   #-44h, r3
  FFF68649  7F8F              smovf
  FFF6864B  3F6702            rtsd    #8, r6-r7
