; ============================================================================
; Function: sub_FFF5406F
; Address:  0xFFF5406F - 0xFFF5409D (size=46 bytes, chunks=1)
; Callers (4):
;   <- 0xFFF3B5B6 (sub_FFF3B566) [Code_Near_Call]
;   <- 0xFFF3B789 (sub_FFF3B75A) [Code_Near_Call]
;   <- 0xFFF3B883 (sub_FFF3B86F) [Code_Near_Call]
;   <- 0xFFF3B916 (sub_FFF3B8FC) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF5AEB1 (sub_FFF5AEB1) [Code_Near_Call]
; ============================================================================

sub_FFF5406F:
  ; XREF IN: 0xFFF3B5B6(Code_Near_Call), 0xFFF3B789(Code_Near_Call), 0xFFF3B883(Code_Near_Call), 0xFFF3B916(Code_Near_Call)
  FFF5406F  6E67              pushm   r6-r7
  FFF54071  EF17              mov.l   r1, r7
  FFF54073  6606              mov.l   #0, r6
loc_FFF54075:
  ; XREF IN: 0xFFF5408F(Code_Near_Jump)
  FFF54075  5B77              movu.b  r7, r7
  FFF54077  FB4244CF0000      mov.l   #byte_CF44, r4  ; XREF OUT: 0x0000CF44:byte_CF44
  FFF5407D  FEC741            movu.b  [r7, r4], r1
  FFF54080  05316E00          bsr.a   sub_FFF5AEB1  ; XREF OUT: 0xFFF5AEB1:sub_FFF5AEB1
  FFF54084  6101              cmp     #0, r1
  FFF54086  13                beq.s   loc_FFF54089  ; XREF OUT: 0xFFF54089:loc_FFF54089
  FFF54087  6216              add     #1, r6
loc_FFF54089:
  ; XREF IN: 0xFFF54086(Code_Near_Jump)
  FFF54089  EF75              mov.l   r7, r5
  FFF5408B  6017              sub     #1, r7
  FFF5408D  6105              cmp     #0, r5
  FFF5408F  21E6              bne.b   loc_FFF54075  ; XREF OUT: 0xFFF54075:loc_FFF54075
  FFF54091  5B66              movu.b  r6, r6
  FFF54093  6106              cmp     #0, r6
  FFF54095  13                beq.s   loc_FFF54098  ; XREF OUT: 0xFFF54098:loc_FFF54098
  FFF54096  6016              sub     #1, r6
loc_FFF54098:
  ; XREF IN: 0xFFF54095(Code_Near_Jump)
  FFF54098  5B61              movu.b  r6, r1
  FFF5409A  3F6702            rtsd    #8, r6-r7
