; ============================================================================
; Function: sub_FFF2B808
; Address:  0xFFF2B808 - 0xFFF2B87B (size=115 bytes, chunks=1)
; Callers (6):
;   <- 0xFFF1F90B (sub_FFF239AC) [Code_Near_Call]
;   <- 0xFFF2C00D (sub_FFF2BEFF) [Code_Near_Call]
;   <- 0xFFF2C174 (sub_FFF2C161) [Code_Near_Call]
;   <- 0xFFF2C1F2 (sub_FFF2C1DF) [Code_Near_Jump]
;   <- 0xFFF2C97B (sub_FFF2C977) [Code_Near_Call]
;   <- 0xFFF2CDEC (sub_FFF2ACDD) [Code_Near_Jump]
; Callees (4):
;   -> 0xFFF2B7F1 (sub_FFF2B7F1) [Code_Near_Call]
;   -> 0xFFF3BE25 (sub_FFF3BE25) [Code_Near_Call]
;   -> 0xFFF6B491 (sub_FFF6B491) [Code_Near_Call]
;   -> 0xFFF6B639 (sub_FFF6B639) [Code_Near_Call]
; ============================================================================

sub_FFF2B808:
  ; XREF IN: 0xFFF1F90B(Code_Near_Call), 0xFFF2C00D(Code_Near_Call), 0xFFF2C174(Code_Near_Call), 0xFFF2C1F2(Code_Near_Jump), 0xFFF2C97B(Code_Near_Call), 0xFFF2CDEC(Code_Near_Jump)
  FFF2B808  7EA6              push.l  r6
  FFF2B80A  FB5222340000      mov.l   #byte_3422, r5  ; XREF OUT: 0x00003422:byte_3422
  FFF2B810  FB6220340000      mov.l   #byte_3420, r6  ; XREF OUT: 0x00003420:byte_3420
  FFF2B816  5C52              movu.w  [r5], r2
  FFF2B818  5C61              movu.w  [r6], r1
  FFF2B81A  39D7FF            bsr.w   sub_FFF2B7F1  ; XREF OUT: 0xFFF2B7F1:sub_FFF2B7F1
  FFF2B81D  FBF2CFC00000      mov.l   #byte_C0CF, r15  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF2B823  5DF105            movu.w  0Ah[r15], r1
  FFF2B826  05FF0501          bsr.a   sub_FFF3BE25  ; XREF OUT: 0xFFF3BE25:sub_FFF3BE25
  FFF2B82A  6111              cmp     #1, r1
  FFF2B82C  2124              bne.b   loc_FFF2B850  ; XREF OUT: 0xFFF2B850:loc_FFF2B850
  FFF2B82E  5C65              movu.w  [r6], r5
  FFF2B830  FB228AAF0000      mov.l   #byte_AF8A, r2  ; XREF OUT: 0x0000AF8A:byte_AF8A
  FFF2B836  6335              mul     #3, r5
  FFF2B838  4B52              add     r5, r2
  FFF2B83A  FB52A8360000      mov.l   #byte_36A8, r5  ; XREF OUT: 0x000036A8:byte_36A8
  FFF2B840  B15D              movu.b  5[r5], r5
  FFF2B842  FB125CC60000      mov.l   #byte_C65C, r1  ; XREF OUT: 0x0000C65C:byte_C65C
  FFF2B848  6335              mul     #3, r5
  FFF2B84A  4B51              add     r5, r1
  FFF2B84C  6633              mov.l   #3, r3
  FFF2B84E  7F8F              smovf
loc_FFF2B850:
  ; XREF IN: 0xFFF2B82C(Code_Near_Jump)
  FFF2B850  FBF2CFC00000      mov.l   #byte_C0CF, r15  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF2B856  5DF505            movu.w  0Ah[r15], r5
  FFF2B859  755534            cmp     #34h, r5 ; '4'
  FFF2B85C  1A                bne.s   loc_FFF2B866  ; XREF OUT: 0xFFF2B866:loc_FFF2B866
  FFF2B85D  5C61              movu.w  [r6], r1
  FFF2B85F  0532FC03          bsr.a   sub_FFF6B491  ; XREF OUT: 0xFFF6B491:sub_FFF6B491
  FFF2B863  3F6601            rtsd    #4, r6-r6
loc_FFF2B866:
  ; XREF IN: 0xFFF2B85C(Code_Near_Jump)
  FFF2B866  755535            cmp     #35h, r5 ; '5'
  FFF2B869  11                beq.s   loc_FFF2B872  ; XREF OUT: 0xFFF2B872:loc_FFF2B872
  FFF2B86A  755572            cmp     #72h, r5 ; 'r'
  FFF2B86D  15                beq.s   loc_FFF2B872  ; XREF OUT: 0xFFF2B872:loc_FFF2B872
  FFF2B86E  755573            cmp     #73h, r5 ; 's'
  FFF2B871  1F                bne.s   loc_FFF2B878  ; XREF OUT: 0xFFF2B878:loc_FFF2B878
loc_FFF2B872:
  ; XREF IN: 0xFFF2B869(Code_Near_Jump), 0xFFF2B86D(Code_Near_Jump)
  FFF2B872  5C61              movu.w  [r6], r1
  FFF2B874  05C5FD03          bsr.a   sub_FFF6B639  ; XREF OUT: 0xFFF6B639:sub_FFF6B639
loc_FFF2B878:
  ; XREF IN: 0xFFF2B871(Code_Near_Jump)
  FFF2B878  3F6601            rtsd    #4, r6-r6
