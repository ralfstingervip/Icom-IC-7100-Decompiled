; ============================================================================
; Function: sub_FFF0E479
; Address:  0xFFF0E479 - 0xFFF0E487 (size=14 bytes, chunks=1)
; Callers (57):
;   <- 0xFFF04BCE (sub_FFF3F4EB) [Code_Near_Call]
;   <- 0xFFF04C08 (sub_FFF04BFE) [Code_Near_Call]
;   <- 0xFFF04C29 (sub_FFF04C1A) [Code_Near_Call]
;   <- 0xFFF0526D (sub_FFF05171) [Code_Near_Call]
;   <- 0xFFF05806 (sub_FFF057CA) [Code_Near_Call]
;   <- 0xFFF0582F (sub_FFF05814) [Code_Near_Call]
;   <- 0xFFF08892 (sub_FFF0887C) [Code_Near_Call]
;   <- 0xFFF08C41 (sub_FFF08C33) [Code_Near_Call]
;   <- 0xFFF09B2F (sub_FFF09B14) [Code_Near_Call]
;   <- 0xFFF0A7E5 (sub_FFF0A7DB) [Code_Near_Call]
;   <- 0xFFF0A90A (sub_FFF0A900) [Code_Near_Call]
;   <- 0xFFF0B27E (sub_FFF0B270) [Code_Near_Call]
;   <- 0xFFF0B643 (sub_FFF0B635) [Code_Near_Call]
;   <- 0xFFF0FAF4 (sub_FFF0FABC) [Code_Near_Call]
;   <- 0xFFF0FFE8 (sub_FFF0FFDE) [Code_Near_Call]
;   <- 0xFFF10082 (sub_FFF10061) [Code_Near_Call]
;   <- 0xFFF128F3 (sub_FFF1268F) [Code_Near_Call]
;   <- 0xFFF128FB (sub_FFF1268F) [Code_Near_Call]
;   <- 0xFFF13FA7 (sub_FFF13F93) [Code_Near_Call]
;   <- 0xFFF18889 (sub_FFF18866) [Code_Near_Call]
;   <- 0xFFF1D701 (sub_FFF1D6DD) [Code_Near_Jump]
;   <- 0xFFF1E277 (sub_FFF1E125) [Code_Near_Call]
;   <- 0xFFF1EE08 (sub_FFF1EDFE) [Code_Near_Call]
;   <- 0xFFF1F0A5 (sub_FFF1F09B) [Code_Near_Call]
;   <- 0xFFF1F352 (sub_FFF1F33F) [Code_Near_Call]
;   <- 0xFFF205E5 (sub_FFF205B8) [Code_Near_Call]
;   <- 0xFFF20742 (sub_FFF2070A) [Code_Near_Call]
;   <- 0xFFF2075F (sub_FFF2070A) [Code_Near_Call]
;   <- 0xFFF207A3 (sub_FFF2076D) [Code_Near_Call]
;   <- 0xFFF20830 (sub_FFF2076D) [Code_Near_Call]
;   <- 0xFFF20911 (sub_FFF208FF) [Code_Near_Call]
;   <- 0xFFF20957 (sub_FFF20941) [Code_Near_Call]
;   <- 0xFFF21478 (sub_FFF21456) [Code_Near_Call]
;   <- 0xFFF2151A (sub_FFF21507) [Code_Near_Call]
;   <- 0xFFF21557 (sub_FFF21546) [Code_Near_Call]
;   <- 0xFFF215C4 (sub_FFF215BA) [Code_Near_Call]
;   <- 0xFFF215EE (sub_FFF215E0) [Code_Near_Call]
;   <- 0xFFF22DAF (sub_FFF22E6C) [Code_Near_Call]
;   <- 0xFFF235B2 (sub_FFF235A6) [Code_Near_Call]
;   <- 0xFFF23601 (sub_FFF235F7) [Code_Near_Call]
;   <- 0xFFF23640 (sub_FFF23636) [Code_Near_Call]
;   <- 0xFFF25BB1 (sub_FFF25BA3) [Code_Near_Call]
;   <- 0xFFF25D39 (sub_FFF25D2F) [Code_Near_Call]
;   <- 0xFFF25E9B (sub_FFF25E7C) [Code_Near_Call]
;   <- 0xFFF26068 (sub_FFF2652E) [Code_Near_Call]
;   <- 0xFFF2786F (sub_FFF27863) [Code_Near_Call]
;   <- 0xFFF278ED (sub_FFF278DB) [Code_Near_Call]
;   <- 0xFFF359F3 (sub_FFF359DB) [Code_Near_Call]
;   <- 0xFFF3F645 (sub_FFF3F546) [Code_Near_Call]
;   <- 0xFFF41390 (sub_FFF41339) [Code_Near_Call]
;   ... (7 more callers)
; ============================================================================

sub_FFF0E479:
  ; XREF IN: 0xFFF04BCE(Code_Near_Call), 0xFFF04C08(Code_Near_Call), 0xFFF04C29(Code_Near_Call), 0xFFF0526D(Code_Near_Call), 0xFFF05806(Code_Near_Call), 0xFFF0582F(Code_Near_Call), 0xFFF08892(Code_Near_Call), 0xFFF08C41(Code_Near_Call), ... (+49)
  FFF0E479  64F1              and     #0Fh, r1
  FFF0E47B  FB428682F9FF      mov.l   #unk_FFF98286, r4  ; XREF OUT: 0xFFF98286:unk_FFF98286
  FFF0E481  6C11              shll    #1, r1
  FFF0E483  FEC141            movu.b  [r1, r4], r1
  FFF0E486  02                rts
