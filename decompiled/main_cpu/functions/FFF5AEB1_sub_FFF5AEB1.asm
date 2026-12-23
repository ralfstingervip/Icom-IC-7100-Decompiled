; ============================================================================
; Function: sub_FFF5AEB1
; Address:  0xFFF5AEB1 - 0xFFF5AEE3 (size=50 bytes, chunks=1)
; Callers (6):
;   <- 0xFFF53752 (sub_FFF53710) [Code_Near_Call]
;   <- 0xFFF5393C (sub_FFF537EE) [Code_Near_Call]
;   <- 0xFFF54050 (sub_FFF54024) [Code_Near_Call]
;   <- 0xFFF54080 (sub_FFF5406F) [Code_Near_Call]
;   <- 0xFFF540AF (sub_FFF5409D) [Code_Near_Call]
;   <- 0xFFF5AF41 (sub_FFF5AF1B) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF57B6D (sub_FFF57B6D) [Code_Near_Call]
; ============================================================================

sub_FFF5AEB1:
  ; XREF IN: 0xFFF53752(Code_Near_Call), 0xFFF5393C(Code_Near_Call), 0xFFF54050(Code_Near_Call), 0xFFF54080(Code_Near_Call), 0xFFF540AF(Code_Near_Call), 0xFFF5AF41(Code_Near_Call)
  FFF5AEB1  7EA6              push.l  r6
  FFF5AEB3  6080              sub     #8, sp
  FFF5AEB5  5B15              movu.b  r1, r5
  FFF5AEB7  FB22EDEB0000      mov.l   #byte_EBED, r2  ; XREF OUT: 0x0000EBED:byte_EBED
  FFF5AEBD  6375              mul     #7, r5
  FFF5AEBF  4B52              add     r5, r2
  FFF5AEC1  EF01              mov.l   sp, r1
  FFF5AEC3  05AACCFF          bsr.a   sub_FFF57B6D  ; XREF OUT: 0xFFF57B6D:sub_FFF57B6D
  FFF5AEC7  FB42ECEB0000      mov.l   #byte_EBEC, r4  ; XREF OUT: 0x0000EBEC:byte_EBEC
  FFF5AECD  5A45F505          movu.b  5F5h[r4], r5
  FFF5AED1  6616              mov.l   #1, r6
  FFF5AED3  6105              cmp     #0, r5
  FFF5AED5  11                beq.s   loc_FFF5AEDE  ; XREF OUT: 0xFFF5AEDE:loc_FFF5AEDE
  FFF5AED6  5805              movu.b  8+var_8[sp], r5
  FFF5AED8  75552F            cmp     #2Fh, r5 ; '/'
  FFF5AEDB  1B                bne.s   loc_FFF5AEDE  ; XREF OUT: 0xFFF5AEDE:loc_FFF5AEDE
  FFF5AEDC  6606              mov.l   #0, r6
loc_FFF5AEDE:
  ; XREF IN: 0xFFF5AED5(Code_Near_Jump), 0xFFF5AEDB(Code_Near_Jump)
  FFF5AEDE  EF61              mov.l   r6, r1
  FFF5AEE0  3F6603            rtsd    #0Ch, r6-r6
